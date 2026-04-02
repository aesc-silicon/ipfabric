# SPDX-FileCopyrightText: 2026 aesc silicon
# SPDX-License-Identifier: CERN-OHL-W-2.0
"""ipfab - maintainer tool for packaging, archiving, and publishing IP blocks."""

import argparse
import hashlib
import json
import os
import shutil
import subprocess
import sys
import tarfile
import urllib.error
import urllib.request
import xml.etree.ElementTree as ET
from pathlib import Path
from xml.dom import minidom

import boto3
import yaml

IPXACT_NS = "http://www.accellera.org/XMLSchema/IPXACT/1685-2014"
XSI_NS = "http://www.w3.org/2001/XMLSchema-instance"

# Map canonical PDK names to their ORFS platform directory names.
_ORFS_PDK_MAP = {
    "ihp-sg13g2": "ihp-sg13g2",
    "sky130A":    "sky130hd",
    "gf180mcuD":  "gf180",
}

# Map canonical corner names to PDK-specific ORFS output suffixes.
# PDKs not listed here use the defaults (slow/typ/fast).
_CORNER_MAP = {
    "gf180mcuD": {"slow": "WC", "typ": "TT", "fast": "BC"},
}


def _git_info() -> dict:
    """Return commit hash, branch name, and dirty flag for the current repo."""
    def _run(*cmd):
        return subprocess.check_output(cmd, stderr=subprocess.DEVNULL).decode().strip()

    commit = _run("git", "rev-parse", "HEAD")
    branch = _run("git", "rev-parse", "--abbrev-ref", "HEAD")
    dirty = bool(_run("git", "status", "--porcelain"))
    return {"commit": commit, "branch": branch, "dirty": dirty}


def _check_clean_repo(allow_dirty: bool):
    """Abort if the git working tree is dirty, unless allow_dirty is set."""
    try:
        info = _git_info()
    except subprocess.CalledProcessError:
        raise RuntimeError("Not inside a git repository")

    if info["dirty"] and not allow_dirty:
        raise RuntimeError(
            "Repository has uncommitted changes - build is not reproducible.\n"
            "Commit or stash your changes, or pass --allow-dirty to override."
        )


def _corners(pdk: str) -> dict:
    return _CORNER_MAP.get(pdk, {"slow": "slow", "typ": "typ", "fast": "fast"})


def func_package(args):
    """Assemble a package directory from sources and ORFS build artefacts."""
    _check_clean_repo(args.allow_dirty)
    git = _git_info()

    ip_path = Path(args.ip)
    pkg_dir = Path(args.project_dir) / "packages" / ip_path / args.pdk
    src_dir = Path(args.project_dir) / "sources" / ip_path
    if not src_dir.is_dir():
        raise FileNotFoundError(f"Source directory not found: {src_dir}")

    # Preserve existing package section before copytree overwrites the manifest
    existing_package = {}
    pkg_manifest_path = pkg_dir / "manifest.yml"
    if pkg_manifest_path.exists():
        with open(pkg_manifest_path, encoding="utf-8") as f:
            existing_manifest = yaml.safe_load(f)
        existing_package = existing_manifest.get("package") or {}

    print(f"Creating package directory {pkg_dir}")
    pkg_dir.mkdir(parents=True, exist_ok=True)

    print(f"Copying source files from {src_dir}")
    shutil.copytree(src_dir, pkg_dir, dirs_exist_ok=True,
                    ignore=shutil.ignore_patterns("__pycache__", args.pdk))

    pdk_src_dir = src_dir / args.pdk
    if pdk_src_dir.is_dir():
        shutil.copytree(pdk_src_dir, pkg_dir, dirs_exist_ok=True,
                        ignore=shutil.ignore_patterns("__pycache__"))

    _package_macro(pkg_dir, args, args.macro)
    _update_manifest(pkg_dir, args.macro, args.pdk, existing_package, git)
    _generate_ipxact(pkg_dir, pkg_dir, args.macro)


def _package_macro(pkg_dir, args, macro):
    build_dir = Path(args.project_dir) / "build" / Path(args.ip) / macro
    if not build_dir.is_dir():
        raise FileNotFoundError(f"Build directory not found: {build_dir}")

    for dir_ in ("gds", "lef", "netlist", "lib", f"reports/{macro}", f"signoff/{macro}"):
        (pkg_dir / dir_).mkdir(parents=True, exist_ok=True)

    orfs_pdk = args.orfs_pdk or _ORFS_PDK_MAP.get(args.pdk, args.pdk)
    report_dir = build_dir / f"orfs/reports/{orfs_pdk}/{macro}/base/"
    result_dir = build_dir / f"orfs/results/{orfs_pdk}/{macro}/base/"
    object_dir = build_dir / f"orfs/objects/{orfs_pdk}/{macro}/base/"
    print(f"Copying build artifacts for {macro} from {result_dir}")
    shutil.copy(result_dir / "6_final.gds", pkg_dir / f"gds/{macro}.gds")
    shutil.copy(result_dir / f"{macro}.lef", pkg_dir / f"lef/{macro}.lef")
    shutil.copy(result_dir / "6_final.v", pkg_dir / f"netlist/{macro}.v")
    shutil.copy(result_dir / "6_final.sdc", pkg_dir / f"netlist/{macro}.sdc")
    shutil.copy(result_dir / "6_final.spef", pkg_dir / f"netlist/{macro}.spef")
    shutil.copy(result_dir / "6_final.cdl", pkg_dir / f"netlist/{macro}.cdl")
    c = _corners(args.pdk)
    shutil.copy(result_dir / f"{macro}_{c['slow']}.lib", pkg_dir / f"lib/{macro}_slow.lib")
    shutil.copy(result_dir / f"{macro}_{c['typ']}.lib", pkg_dir / f"lib/{macro}_typ.lib")
    shutil.copy(result_dir / f"{macro}_{c['fast']}.lib", pkg_dir / f"lib/{macro}_fast.lib")

    shutil.copy(report_dir / "6_finish.rpt", pkg_dir / "reports" / macro)
    for f in report_dir.rglob("*.webp"):
        shutil.copy(f, pkg_dir / "reports" / macro)

    verification_dir = build_dir / f"verification/{args.pdk}"
    for check in ("drc", "lvs", "test"):
        check_src = verification_dir / check
        check_dst = pkg_dir / "signoff" / macro / check
        if not check_src.is_dir():
            continue
        check_dst.mkdir(parents=True, exist_ok=True)
        if check == "drc":
            for f in check_src.glob("*.lyrdb"):
                shutil.copy(f, check_dst)
        elif check == "lvs":
            for f in check_src.glob("*.lvsdb"):
                shutil.copy(f, check_dst)
        elif check == "test":
            results = check_src / "results.xml"
            if results.exists():
                shutil.copy(results, check_dst)


def _update_manifest(pkg_dir: Path, macro: str, pdk: str,
                     existing_package: dict | None = None, git: dict | None = None):
    if existing_package is None:
        existing_package = {}

    manifest_path = pkg_dir / "manifest.yml"
    if not manifest_path.exists():
        return

    with open(manifest_path, encoding="utf-8") as f:
        manifest = yaml.safe_load(f)

    version = manifest.get("version", "0.0.0")
    existing_macros = {m["name"]: m for m in existing_package.get("macros", [])}

    existing_macros[macro] = {
        "name": macro,
        "gds": f"gds/{macro}.gds",
        "lef": f"lef/{macro}.lef",
        "lib": {
            "typ": f"lib/{macro}_typ.lib",
            "fast": f"lib/{macro}_fast.lib",
            "slow": f"lib/{macro}_slow.lib",
        },
        "netlist": {
            "verilog": f"netlist/{macro}.v",
            "cdl": f"netlist/{macro}.cdl",
            "spef": f"netlist/{macro}.spef",
            "sdc": f"netlist/{macro}.sdc",
        },
        "signoff": {
            "drc": f"signoff/{macro}/drc/",
            "lvs": f"signoff/{macro}/lvs/",
            "test": f"signoff/{macro}/test/results.xml",
        },
        "reports": f"reports/{macro}/",
    }

    manifest["package"] = {
        "pdk": pdk,
        "version": version,
        "macros": list(existing_macros.values()),
        "build": {
            "commit": git["commit"],
            "branch": git["branch"],
            "dirty": git["dirty"],
        } if git else {},
    }

    with open(manifest_path, "w", encoding="utf-8") as f:
        yaml.dump(manifest, f, default_flow_style=False, sort_keys=False, allow_unicode=True)

    print(f"Updated manifest at {manifest_path}")


def _ipxact_bus_interface(root, bi_tag, macro_def, interface):
    """Append a busInterfaces element to root for the given interface."""
    bus_type_map = {
        "APB3": {
            "vendor": "amba.com", "library": "AMBA3",
            "name": "APB", "version": "r1p0",
        },
        "Wishbone": {
            "vendor": "wishbone.org", "library": "wishbone",
            "name": "Wishbone", "version": "B4",
        },
    }

    def sub(parent, name, text=None):
        el = ET.SubElement(parent, bi_tag(name))
        if text is not None:
            el.text = str(text)
        return el

    bus_ifaces = sub(root, "busInterfaces")
    bi = sub(bus_ifaces, "busInterface")
    sub(bi, "name", interface)

    bus_type_attrs = bus_type_map.get(
        interface,
        {"vendor": "", "library": "", "name": interface, "version": "1.0"},
    )
    ET.SubElement(bi, bi_tag("busType"), bus_type_attrs)
    sub(bi, "slave")

    port_maps = sub(bi, "portMaps")
    for port in macro_def.get("ports", []):
        if port.get("interface") != "bus":
            continue
        pm = sub(port_maps, "portMap")
        logical_name = port["name"]
        for prefix in ("io_bus_", "io_"):
            if logical_name.startswith(prefix):
                logical_name = logical_name[len(prefix):]
                break
        sub(sub(pm, "logicalPort"), "name", logical_name)
        sub(sub(pm, "physicalPort"), "name", port["name"])


def _ipxact_model_ports(root, bi_tag, macro_def):
    """Append a model/ports element to root."""
    direction_map = {"input": "in", "output": "out", "inout": "inout"}

    def sub(parent, name, text=None):
        el = ET.SubElement(parent, bi_tag(name))
        if text is not None:
            el.text = str(text)
        return el

    ports_el = sub(sub(root, "model"), "ports")
    for port in macro_def.get("ports", []):
        p = sub(ports_el, "port")
        sub(p, "name", port["name"])
        wire = sub(p, "wire")
        sub(wire, "direction", direction_map.get(port["direction"], "in"))
        width = port.get("width", 1)
        if width > 1:
            vector = sub(sub(wire, "vectors"), "vector")
            sub(vector, "left", width - 1)
            sub(vector, "right", 0)


def _generate_ipxact(ip_dir: Path, pkg_dir: Path, macro_name: str):
    """Generate an IP-XACT XML file for the named macro."""
    manifest_path = pkg_dir / "manifest.yml"
    if not manifest_path.exists():
        return

    with open(manifest_path, encoding="utf-8") as f:
        manifest = yaml.safe_load(f)

    macro_def = next((m for m in manifest.get("macros", []) if m["name"] == macro_name), None)
    if not macro_def:
        return

    ET.register_namespace("ipxact", IPXACT_NS)
    ET.register_namespace("xsi", XSI_NS)

    def tag(name):
        return f"{{{IPXACT_NS}}}{name}"

    def sub(parent, name, text=None):
        el = ET.SubElement(parent, tag(name))
        if text is not None:
            el.text = str(text)
        return el

    root = ET.Element(tag("component"))
    root.set(f"{{{XSI_NS}}}schemaLocation",
             f"{IPXACT_NS} {IPXACT_NS}/index.xsd")

    sub(root, "vendor", manifest["vendor"])
    sub(root, "library", manifest["library"])
    sub(root, "name", macro_name)
    sub(root, "version", manifest["version"])

    interface = macro_def.get("interface")
    if interface:
        _ipxact_bus_interface(root, tag, macro_def, interface)

    _ipxact_model_ports(root, tag, macro_def)

    raw = ET.tostring(root, encoding="unicode", xml_declaration=False)
    pretty = minidom.parseString(raw).toprettyxml(indent="  ", encoding="UTF-8")

    ipxact_dir = ip_dir / "ipxact"
    ipxact_dir.mkdir(exist_ok=True)
    filename = (
        f"{manifest['vendor']}.{manifest['library']}"
        f".{macro_name}.{manifest['version']}.xml"
    )
    (ipxact_dir / filename).write_bytes(pretty)
    print(f"Generated IP-XACT: {ipxact_dir / filename}")


def func_archive(args):
    """Create a compressed release archive and SHA256 checksum."""
    ip_path = Path(args.ip)
    pkg_dir = Path(args.project_dir) / "packages" / ip_path / args.pdk

    manifest_path = pkg_dir / "manifest.yml"
    if not manifest_path.exists():
        raise FileNotFoundError(f"manifest.yml not found in {pkg_dir} - run 'package' first")

    with open(manifest_path, encoding="utf-8") as f:
        manifest = yaml.safe_load(f)

    version = manifest.get("version", "0.0.0")
    ip_name = ip_path.name
    archive_name = f"{ip_name}-{args.pdk}-{version}.tar.gz"
    archive_path = pkg_dir.parent / archive_name
    arcname = f"{ip_name}-{args.pdk}-{version}"

    print(f"Creating archive {archive_path}")
    with tarfile.open(archive_path, "w:gz") as tar:
        tar.add(pkg_dir, arcname=arcname)

    sha256 = hashlib.sha256(archive_path.read_bytes()).hexdigest()
    checksum_path = archive_path.with_suffix(".tar.gz.sha256")
    checksum_path.write_text(f"{sha256}  {archive_name}\n", encoding="utf-8")

    print(f"Done: {archive_path}")
    print(f"SHA256: {sha256}")


def _upload_to_r2(archive_path: Path, r2_key: str, sha256: str):
    """Upload archive to Cloudflare R2 via the S3 API."""
    s3 = boto3.client(
        "s3",
        endpoint_url=os.environ["R2_ENDPOINT"],
        aws_access_key_id=os.environ["R2_ACCESS_KEY_ID"],
        aws_secret_access_key=os.environ["R2_SECRET_ACCESS_KEY"],
        config=boto3.session.Config(signature_version="s3v4"),
    )
    try:
        s3.upload_file(
            str(archive_path),
            os.environ["R2_BUCKET"],
            r2_key,
            ExtraArgs={"Metadata": {"sha256": sha256}},
        )
    except Exception as e:
        raise RuntimeError(f"R2 upload failed: {e}") from e


def _build_publish_payload(manifest: dict, version: str, pdk: str,
                           sha256: str, download_url: str) -> dict:
    """Build the JSON payload for the registry /publish endpoint."""
    macro_keys = ("name", "description", "interface", "width")
    return {
        "vendor": manifest["vendor"],
        "library": manifest["library"],
        "name": manifest["name"],
        "version": version,
        "pdk": pdk,
        "description": manifest.get("description", "").strip(),
        "license": manifest.get("license"),
        "maintainer": manifest.get("maintainer"),
        "sha256": sha256,
        "download_url": download_url,
        "macros": [
            {k: v for k, v in m.items() if k in macro_keys}
            for m in manifest.get("macros", [])
        ],
    }


def _post_to_registry(registry_url: str, payload: dict):
    """POST package metadata to the registry and return the response."""
    data = json.dumps(payload).encode()
    req = urllib.request.Request(
        f"{registry_url.rstrip('/')}/publish",
        data=data,
        headers={
            "Content-Type": "application/json",
            "Authorization": f"Bearer {os.environ['PUBLISH_TOKEN']}",
            "User-Agent": "ipforge/1.0",
        },
        method="POST",
    )
    try:
        with urllib.request.urlopen(req) as resp:
            return json.loads(resp.read())
    except urllib.error.HTTPError as e:
        body = e.read().decode()
        raise RuntimeError(f"Registry error {e.code}: {body}") from e


def func_publish(args):
    """Upload archive to R2 and register the package in the registry."""
    ip_path = Path(args.ip)
    pkg_dir = Path(args.project_dir) / "packages" / ip_path / args.pdk

    manifest_path = pkg_dir / "manifest.yml"
    if not manifest_path.exists():
        raise FileNotFoundError(f"manifest.yml not found in {pkg_dir} - run 'package' first")

    with open(manifest_path, encoding="utf-8") as f:
        manifest = yaml.safe_load(f)

    version = manifest.get("version", "0.0.0")
    ip_name = ip_path.name
    archive_name = f"{ip_name}-{args.pdk}-{version}.tar.gz"
    archive_path = pkg_dir.parent / archive_name
    checksum_path = archive_path.with_suffix(".tar.gz.sha256")

    if not archive_path.exists():
        raise FileNotFoundError(f"Archive not found: {archive_path} - run 'archive' first")
    if not checksum_path.exists():
        raise FileNotFoundError(f"Checksum not found: {checksum_path} - run 'archive' first")

    sha256 = checksum_path.read_text(encoding="utf-8").split()[0]
    r2_key = (
        f"{manifest['vendor']}/{manifest['library']}"
        f"/{ip_name}/{version}/{args.pdk}/{archive_name}"
    )

    print(f"Uploading {archive_name} to R2...")
    _upload_to_r2(archive_path, r2_key, sha256)
    print("Upload complete.")

    download_url = f"{args.registry_url.rstrip('/')}/download/{r2_key}"
    payload = _build_publish_payload(manifest, version, args.pdk, sha256, download_url)
    result = _post_to_registry(args.registry_url, payload)
    print(f"Published: {result.get('download_url')}")


def is_valid_dir(value: str):
    """Argparse type that validates a directory exists."""
    dir_ = Path(value)
    if dir_.is_dir():
        return dir_
    raise argparse.ArgumentTypeError(f"Directory {value} doesn't exist!")


def arguments():
    """Build and parse CLI arguments."""
    parser = argparse.ArgumentParser()
    subparsers = parser.add_subparsers(dest="subcommand")

    common = argparse.ArgumentParser(add_help=False)
    common.add_argument("--project-dir", type=is_valid_dir, required=True)
    common.add_argument("--ip", type=str, required=True)
    common.add_argument("--pdk", type=str, required=True)

    parser_package = subparsers.add_parser("package", parents=[common], help="Package a macro")
    parser_package.add_argument("--macro", type=str, required=True)
    parser_package.add_argument(
        "--orfs-pdk", type=str, default=None,
        help="ORFS PDK name if different from --pdk (e.g. gf180mcuD uses orfs-pdk gf180)",
    )
    parser_package.add_argument(
        "--allow-dirty", action="store_true",
        help="Allow packaging from a repository with uncommitted changes",
    )
    parser_package.set_defaults(func=func_package)

    parser_archive = subparsers.add_parser(
        "archive", parents=[common], help="Create release archive",
    )
    parser_archive.set_defaults(func=func_archive)

    parser_publish = subparsers.add_parser(
        "publish", parents=[common], help="Publish package to registry",
    )
    parser_publish.add_argument(
        "--registry-url", type=str, required=True,
        help="Registry Worker URL",
    )
    parser_publish.set_defaults(func=func_publish)

    return parser, parser.parse_args()


def main():
    """Entry point."""
    parser, args = arguments()

    if not args.subcommand:
        parser.print_help()
        return 1

    try:
        args.func(args)
    except Exception as e:  # pylint: disable=broad-exception-caught
        print(f"error: {e}", file=sys.stderr)
        return 1

    return 0


if __name__ == "__main__":
    sys.exit(main())
