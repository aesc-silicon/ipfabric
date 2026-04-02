# SPDX-FileCopyrightText: 2026 aesc silicon
# SPDX-License-Identifier: CERN-OHL-W-2.0
"""ipforge — discover, fetch, and install open PDK IP packages."""

import argparse
import hashlib
import io
import json
import sys
import tarfile
import textwrap
from pathlib import Path
from typing import NamedTuple

import requests
import yaml

CONFIG_FILE = "ipforge.yml"
LOCK_FILE = "ipforge.lock.yml"
_TIMEOUT = 30


class PackageRef(NamedTuple):
    """Identity of a package in the registry."""
    vendor: str
    library: str
    name: str
    version: str | None
    pdk: str


def _version_tuple(v: str):
    """Convert a version string to a comparable tuple of ints."""
    try:
        return tuple(int(x) for x in v.split("."))
    except ValueError:
        return (0,)


def _latest_version(registry: str, vendor: str, library: str, name: str, pdk: str):
    """Return the latest version string for a package, or None if not found."""
    resp = requests.get(
        f"{registry}/packages/{vendor}/{library}/{name}", timeout=_TIMEOUT,
    )
    resp.raise_for_status()
    results = [p for p in resp.json() if p["pdk"] == pdk]
    if not results:
        return None
    return results[0]["version"]


def find_project_root() -> Path:
    """Walk up from cwd until ipforge.yml is found."""
    for parent in [Path.cwd(), *Path.cwd().parents]:
        if (parent / CONFIG_FILE).exists():
            return parent
    raise FileNotFoundError(f"{CONFIG_FILE} not found — run 'ipforge init' first")


def load_config(project_dir: Path) -> dict:
    """Load ipforge.yml from project_dir."""
    with open(project_dir / CONFIG_FILE, encoding="utf-8") as f:
        return yaml.safe_load(f)


def load_lock(project_dir: Path) -> dict:
    """Load the lock file, returning an empty structure if it does not exist."""
    lock_path = project_dir / LOCK_FILE
    if not lock_path.exists():
        return {"packages": []}
    return yaml.safe_load(lock_path.read_text(encoding="utf-8")) or {"packages": []}


def save_lock(project_dir: Path, lock: dict):
    """Write the lock file."""
    with open(project_dir / LOCK_FILE, "w", encoding="utf-8") as f:
        yaml.dump(lock, f, default_flow_style=False, sort_keys=False)


def library_to_path(library: str) -> Path:
    """Convert a dot/slash library identifier to a filesystem path."""
    return Path(*library.replace("/", ".").split("."))


def parse_package_id(package_id: str):
    """Parse vendor/library/name[@version] into its components."""
    version = None
    if "@" in package_id:
        package_id, version = package_id.rsplit("@", 1)
    parts = package_id.split("/")
    if len(parts) < 3:
        raise ValueError(
            f"Invalid package ID '{package_id}' — expected vendor/library/name[@version]"
        )
    return parts[0], "/".join(parts[1:-1]), parts[-1], version


def func_init(args):
    """Initialise ipforge.yml in the current directory."""
    config_path = Path.cwd() / CONFIG_FILE
    if config_path.exists():
        print(f"{CONFIG_FILE} already exists.")
        return

    config = {"registry": args.registry, "packages_dir": args.packages_dir}
    if args.pdk:
        config["pdk"] = args.pdk

    with open(config_path, "w", encoding="utf-8") as f:
        yaml.dump(config, f, default_flow_style=False, sort_keys=False)
    print(f"Created {CONFIG_FILE}")


def func_remote_list(args):
    """List packages available in the remote registry."""
    project_dir = find_project_root()
    config = load_config(project_dir)
    registry = config["registry"].rstrip("/")

    params = {}
    if args.pdk:
        params["pdk"] = args.pdk
    if args.filter:
        params["filter"] = ",".join(args.filter.split("/"))

    resp = requests.get(f"{registry}/packages", params=params, timeout=_TIMEOUT)
    resp.raise_for_status()
    packages = resp.json()

    if not packages:
        print("No packages found.")
        return

    for i, pkg in enumerate(packages):
        if i > 0:
            print()
        print(f"{pkg['vendor']}/{pkg['library']}/{pkg['name']}@{pkg['version']} [{pkg['pdk']}]")

        desc = (pkg.get("description") or "").strip()
        if desc:
            for line in textwrap.wrap(desc, width=72, initial_indent="  ", subsequent_indent="  "):
                print(line)

        macros = json.loads(pkg.get("macros") or "[]")
        if macros:
            print("  Macros:")
            for m in macros:
                line = f"    {m['name']}"
                if m.get("interface"):
                    line += f"  [{m['interface']}]"
                if m.get("width"):
                    line += f"  {m['width']}-bit"
                if m.get("description"):
                    line += f"  {m['description']}"
                print(line)


def _extract_tarball(content: bytes, dest: Path):
    """Extract a .tar.gz archive into dest, stripping the top-level directory."""
    with tarfile.open(fileobj=io.BytesIO(content), mode="r:gz") as tar:
        members = []
        for member in tar.getmembers():
            parts = Path(member.name).parts
            if len(parts) <= 1:
                continue
            member.name = str(Path(*parts[1:]))
            members.append(member)
        try:
            tar.extractall(dest, members=members, filter="data")
        except TypeError:
            tar.extractall(dest, members=members)


def _fetch_and_install(config: dict, project_dir: Path, pkg_ref: PackageRef) -> dict:
    """Download, verify, and extract a package; return the lock entry."""
    registry = config["registry"].rstrip("/")
    vendor, library, name, version, pdk = pkg_ref

    if not version:
        resp = requests.get(
            f"{registry}/packages/{vendor}/{library}/{name}", timeout=_TIMEOUT,
        )
        resp.raise_for_status()
        results = [p for p in resp.json() if p["pdk"] == pdk]
        if not results:
            raise ValueError(f"No releases found for {vendor}/{library}/{name} [{pdk}]")
        pkg = results[0]
        version = pkg["version"]
    else:
        resp = requests.get(
            f"{registry}/packages/{vendor}/{library}/{name}/{version}/{pdk}",
            timeout=_TIMEOUT,
        )
        resp.raise_for_status()
        pkg = resp.json()

    print(f"Downloading {name}@{version} [{pdk}]...")
    dl = requests.get(pkg["download_url"], timeout=_TIMEOUT)
    dl.raise_for_status()

    computed = hashlib.sha256(dl.content).hexdigest()
    if computed != pkg["sha256"]:
        raise ValueError(f"Checksum mismatch: expected {pkg['sha256']}, got {computed}")

    dest = project_dir / config["packages_dir"] / library_to_path(library) / name / pdk
    dest.mkdir(parents=True, exist_ok=True)
    _extract_tarball(dl.content, dest)
    print(f"Installed to {dest}")

    return {
        "vendor": vendor, "library": library, "name": name,
        "version": version, "pdk": pdk,
        "sha256": pkg["sha256"], "download_url": pkg["download_url"],
    }


def func_remote_fetch(args):
    """Fetch and install a single package by ID."""
    project_dir = find_project_root()
    config = load_config(project_dir)
    lock = load_lock(project_dir)

    pdk = args.pdk or config.get("pdk")
    if not pdk:
        raise ValueError(
            "--pdk is required (or set a default pdk in ipforge.yml via 'ipforge init')"
        )

    vendor, library, name, version = parse_package_id(args.package)
    entry = _fetch_and_install(config, project_dir, PackageRef(vendor, library, name, version, pdk))

    pkgs = [p for p in lock.get("packages", []) if not (
        p["vendor"] == vendor and p["library"] == library and
        p["name"] == name and p["pdk"] == pdk
    )]
    pkgs.append(entry)
    lock["packages"] = pkgs
    save_lock(project_dir, lock)
    print(f"Updated {LOCK_FILE}")


def func_remote_install(_args):
    """Install all packages from the lock file that are not already present."""
    project_dir = find_project_root()
    config = load_config(project_dir)
    lock = load_lock(project_dir)

    packages = lock.get("packages", [])
    if not packages:
        print("No packages in lock file.")
        return

    installed = 0
    for pkg in packages:
        dest = (
            project_dir / config["packages_dir"]
            / library_to_path(pkg["library"]) / pkg["name"] / pkg["pdk"]
        )
        if dest.exists():
            print(f"Already installed: {pkg['name']}@{pkg['version']} [{pkg['pdk']}]")
            continue
        ref = PackageRef(pkg["vendor"], pkg["library"], pkg["name"], pkg["version"], pkg["pdk"])
        _fetch_and_install(config, project_dir, ref)
        installed += 1

    print(f"\n{installed} package(s) installed.")


def func_status(_args):
    """Show local packages and whether newer versions are available."""
    project_dir = find_project_root()
    config = load_config(project_dir)
    lock = load_lock(project_dir)
    registry = config["registry"].rstrip("/")

    packages = lock.get("packages", [])
    if not packages:
        print("No packages in lock file.")
        return

    for pkg in packages:
        local = pkg["version"]
        latest = _latest_version(registry, pkg["vendor"], pkg["library"], pkg["name"], pkg["pdk"])
        identity = f"{pkg['vendor']}/{pkg['library']}/{pkg['name']}@{local} [{pkg['pdk']}]"
        if latest is None:
            print(f"{identity}  not found in registry")
        elif _version_tuple(latest) > _version_tuple(local):
            print(f"{identity}  update available: {latest}")
        else:
            print(f"{identity}  up to date")


def func_remote_update(_args):
    """Update all outdated packages to their latest versions."""
    project_dir = find_project_root()
    config = load_config(project_dir)
    lock = load_lock(project_dir)
    registry = config["registry"].rstrip("/")

    packages = lock.get("packages", [])
    if not packages:
        print("No packages in lock file.")
        return

    updated = 0
    for pkg in packages:
        latest = _latest_version(registry, pkg["vendor"], pkg["library"], pkg["name"], pkg["pdk"])
        if latest is None:
            print(f"{pkg['name']} [{pkg['pdk']}]  not found in registry, skipping")
            continue
        if _version_tuple(latest) <= _version_tuple(pkg["version"]):
            print(f"{pkg['name']}@{pkg['version']} [{pkg['pdk']}]  up to date")
            continue

        print(f"{pkg['name']}@{pkg['version']} -> {latest} [{pkg['pdk']}]")
        ref = PackageRef(pkg["vendor"], pkg["library"], pkg["name"], latest, pkg["pdk"])
        entry = _fetch_and_install(config, project_dir, ref)
        pkg.update(entry)
        updated += 1

    save_lock(project_dir, lock)
    print(f"\n{updated} package(s) updated.")


def arguments():
    """Build the argument parser and return (parser, remote_parser, args)."""
    parser = argparse.ArgumentParser(prog="ipforge")
    subparsers = parser.add_subparsers(dest="subcommand")

    p_init = subparsers.add_parser("init", help="Initialize ipforge project")
    p_init.add_argument("registry", help="Registry URL")
    p_init.add_argument("--pdk", default=None, help="Default PDK (e.g. ihp-sg13g2)")
    p_init.add_argument(
        "--packages-dir", default="packages/",
        help="Local packages directory (default: packages/)",
    )
    p_init.set_defaults(func=func_init)

    p_status = subparsers.add_parser("status", help="Show local packages and available updates")
    p_status.set_defaults(func=func_status)

    remote = subparsers.add_parser("remote", help="Remote registry commands")
    remote_sub = remote.add_subparsers(dest="remote_subcommand")

    p_list = remote_sub.add_parser("list", help="List remote packages")
    p_list.add_argument(
        "--filter", type=str, default=None,
        help="Filter by path segments (e.g. digital/io matches digital.*.io)",
    )
    p_list.add_argument("--pdk", type=str, default=None)
    p_list.set_defaults(func=func_remote_list)

    p_fetch = remote_sub.add_parser("fetch", help="Fetch and install a package")
    p_fetch.add_argument("package", help="vendor/library/name[@version]")
    p_fetch.add_argument(
        "--pdk", type=str, default=None, help="PDK (default: pdk from ipforge.yml)",
    )
    p_fetch.set_defaults(func=func_remote_fetch)

    p_install = remote_sub.add_parser("install", help="Install all missing packages from lock file")
    p_install.set_defaults(func=func_remote_install)

    p_update = remote_sub.add_parser("update", help="Update all outdated packages from lock file")
    p_update.set_defaults(func=func_remote_update)

    return parser, remote, parser.parse_args()


def main():
    """Entry point."""
    parser, remote_parser, args = arguments()

    if not args.subcommand:
        parser.print_help()
        return 1

    if args.subcommand == "remote" and not getattr(args, "remote_subcommand", None):
        remote_parser.print_help()
        return 1

    try:
        args.func(args)
        return 0
    except Exception as e:  # pylint: disable=broad-exception-caught
        print(f"error: {e}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
