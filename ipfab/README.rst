.. SPDX-FileCopyrightText: 2026 aesc silicon
.. SPDX-License-Identifier: Apache-2.0

ipfab
=====

Maintainer tool for the ipforge repository. Packages build artefacts into
distributable archives, and publishes them to the registry.

This tool is intended for contributors to the ipforge repository. End users
who only want to consume IPs should install ``ipforge`` from PyPI instead.

Installation
------------

Create a virtual environment::

    python3 -m venv .venv
    source .venv

Install in editable mode from the repository root::

    pip install -e ipfab/

Commands
--------

package
~~~~~~~

::

    ipfab package --project-dir <dir> --ip <library/name> --pdk <pdk> \
                  --macro <macro> [--orfs-pdk <orfs-pdk>]

Assembles a package directory from the source tree and ORFS build output.

- ``--project-dir`` - Repository root (must exist).
- ``--ip`` - IP path relative to ``sources/``, e.g.
  ``digital/peripherals/io/gpio``.
- ``--pdk`` - Target PDK, e.g. ``ihp-sg13g2``.
- ``--macro`` - Macro name to package, e.g. ``gpio_apb_32b``.
- ``--orfs-pdk`` - ORFS PDK name if it differs from ``--pdk``
  (e.g. ``gf180mcuD`` uses ``--orfs-pdk gf180``).

The command:

1. Copies the IP source tree into ``packages/<ip>/<pdk>/``.
2. Copies build artefacts (GDS, LEF, Liberty, netlists, reports, sign-off
   results) from ``build/<ip>/<macro>/orfs/`` and
   ``build/<ip>/verification/<pdk>/``.
3. Updates the ``package:`` section of ``manifest.yml`` with file paths for
   the macro.
4. Generates an IP-XACT XML file in ``packages/<ip>/<pdk>/ipxact/``.

Run ``package`` once per macro. Multiple macros accumulate in the same package
directory::

    ipfab package --project-dir . --ip digital/peripherals/io/gpio \
                  --pdk ihp-sg13g2 --macro gpio_apb_32b
    ipfab package --project-dir . --ip digital/peripherals/io/gpio \
                  --pdk ihp-sg13g2 --macro gpio_wb_32b

archive
~~~~~~~

::

    ipfab archive --project-dir <dir> --ip <library/name> --pdk <pdk>

Creates a compressed archive ready for distribution.

- Reads the version from ``packages/<ip>/<pdk>/manifest.yml``.
- Writes ``packages/<ip>/<ip-name>-<pdk>-<version>.tar.gz``.
- Writes a ``sha256sum``-compatible checksum file alongside the archive.

Run ``archive`` after all macros have been packaged::

    ipfab archive --project-dir . --ip digital/peripherals/io/gpio \
                  --pdk ihp-sg13g2

publish
~~~~~~~

::

    ipfab publish --project-dir <dir> --ip <library/name> --pdk <pdk> \
                  --registry-url <url>

Uploads the archive to R2 and registers the package in the registry.

- Reads the archive and checksum produced by ``archive``.
- Uploads the tarball to Cloudflare R2 via the S3 API.
- POSTs package metadata (vendor, library, name, version, PDK, description,
  macros, SHA256, download URL) to the registry ``/publish`` endpoint.

Required environment variables::

    R2_ENDPOINT          https://<account-id>.r2.cloudflarestorage.com
    R2_ACCESS_KEY_ID     R2 API token key ID
    R2_SECRET_ACCESS_KEY R2 API token secret
    R2_BUCKET            R2 bucket name (e.g. ipforge-packages)
    PUBLISH_TOKEN        Bearer token configured in the registry Worker

Example::

    export R2_ENDPOINT=https://abc123.r2.cloudflarestorage.com
    export R2_ACCESS_KEY_ID=...
    export R2_SECRET_ACCESS_KEY=...
    export R2_BUCKET=ipforge-packages
    export PUBLISH_TOKEN=...

    ipfab publish --project-dir . --ip digital/peripherals/io/gpio \
                  --pdk ihp-sg13g2 \
                  --registry-url https://ipforge-registry.aesc-silicon.io

Full Workflow
-------------

The steps below cover a complete release cycle for a single IP and PDK.
Run the build and sign-off steps for each macro before packaging, then
archive and publish once all macros are ready.

::

    # 1. Build the IP with ORFS (produces build/ artefacts)
    task ip=digital/peripherals/io/gpio macro=gpio_apb_32b PDK=ihp-sg13g2 build

    # 2. Run sign-off (DRC/LVS/simulation)
    task ip=digital/peripherals/io/gpio macro=gpio_apb_32b PDK=ihp-sg13g2 run-drc
    task ip=digital/peripherals/io/gpio macro=gpio_apb_32b PDK=ihp-sg13g2 run-test
    task ip=digital/peripherals/io/gpio macro=gpio_apb_32b PDK=ihp-sg13g2 check-logs
    task ip=digital/peripherals/io/gpio macro=gpio_apb_32b PDK=ihp-sg13g2 check-license

    # 3. Package each macro
    ipfab package --project-dir . --ip digital/peripherals/io/gpio \
                  --pdk ihp-sg13g2 --macro gpio_apb_32b
    ipfab package --project-dir . --ip digital/peripherals/io/gpio \
                  --pdk ihp-sg13g2 --macro gpio_wb_32b

    # 4. Archive
    ipfab archive --project-dir . --ip digital/peripherals/io/gpio \
                  --pdk ihp-sg13g2

    # 5. Publish
    ipfab publish --project-dir . --ip digital/peripherals/io/gpio \
                  --pdk ihp-sg13g2 \
                  --registry-url https://ipforge-registry.aesc-silicon.io

Source Structure
----------------

The tool expects the following layout under ``--project-dir``::

    sources/<ip>/          IP sources (RTL, constraints, tests, manifest.yml)
    sources/<ip>/<pdk>/    PDK-specific overrides (optional)
    build/<ip>/<macro>/    ORFS build output

Packages are assembled in::

    packages/<ip>/<pdk>/

and archives in::

    packages/<ip>/<name>-<pdk>-<version>.tar.gz
