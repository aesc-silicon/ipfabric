#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 aesc silicon
# SPDX-License-Identifier: CERN-OHL-W-2.0
#
# Run DRC for a given PDK. Called from Taskfile.
# Expects PDK_ROOT and PDK to be set in the environment.
#
# Usage: run_drc.sh --gds <path> --topcell <name> --run-dir <path> [--jobs <n>]

set -euo pipefail

GDS=""
TOPCELL=""
RUN_DIR=""
JOBS=$(nproc)

while [[ $# -gt 0 ]]; do
    case "$1" in
        --gds)      GDS="$2";     shift 2 ;;
        --topcell)  TOPCELL="$2"; shift 2 ;;
        --run-dir)  RUN_DIR="$2"; shift 2 ;;
        --jobs)     JOBS="$2";    shift 2 ;;
        *) echo "Unknown argument: $1" >&2; exit 1 ;;
    esac
done

if [[ -z "${PDK:-}" || -z "${PDK_ROOT:-}" ]]; then
    echo "error: PDK and PDK_ROOT must be set in the environment" >&2
    exit 1
fi

if [[ -z "$GDS" || -z "$TOPCELL" || -z "$RUN_DIR" ]]; then
    echo "error: --gds, --topcell and --run-dir are required" >&2
    exit 1
fi

mkdir -p "$RUN_DIR"

PDK_TECH="${PDK_ROOT}/${PDK}/libs.tech"

case "$PDK" in
    ihp-sg13g2)
        python3 "${PDK_TECH}/klayout/tech/drc/run_drc.py" \
            --path    "$GDS" \
            --topcell "$TOPCELL" \
            --run_dir "$RUN_DIR" \
            --mp      "$JOBS" \
            --no_density
        ;;

    sky130A|sky130B)
        klayout -b \
            -r "${PDK_TECH}/klayout/drc/${PDK}.lydrc" \
            -rd input="$GDS" \
            -rd report="${RUN_DIR}/${TOPCELL}_drc.lyrdb"
        ;;

    gf180mcuD)
        klayout -b \
            -r "${PDK_TECH}/klayout/tech/drc/${PDK_FAMILY}.drc" \
            -rd input="$GDS" \
            -rd topcell="$TOPCELL" \
            -rd report="${RUN_DIR}/${TOPCELL}_drc.lyrdb"
        ;;

    *)
        echo "error: unsupported PDK '${PDK}'" >&2
        echo "       supported: ihp-sg13g2, sky130a, sky130b, gf180mcuA-D" >&2
        exit 1
        ;;
esac
