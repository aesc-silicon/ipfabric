#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 aesc silicon
# SPDX-License-Identifier: CERN-OHL-W-2.0
#
# Run LVS for a given PDK. Called from Taskfile.
# Expects PDK_ROOT, PDK and KLAYOUT_HOME to be set in the environment.
#
# Usage: run_lvs.sh --gds <path> --topcell <name> --netlist <cdl> --run-dir <path>

set -euo pipefail

GDS=""
TOPCELL=""
NETLIST=""
RUN_DIR=""

while [[ $# -gt 0 ]]; do
    case "$1" in
        --gds) GDS="$2";     shift 2 ;;
        --topcell) TOPCELL="$2"; shift 2 ;;
        --netlist) NETLIST="$2"; shift 2 ;;
        --netlist-concat) NETLIST_CONCAT="$2"; shift 2 ;;
        --run-dir) RUN_DIR="$2"; shift 2 ;;
        *) echo "Unknown argument: $1" >&2; exit 1 ;;
    esac
done

if [[ -z "${PDK:-}" || -z "${PDK_ROOT:-}" ]]; then
    echo "error: PDK and PDK_ROOT must be set in the environment" >&2
    exit 1
fi

if [[ -z "$GDS" || -z "$TOPCELL" || -z "$NETLIST" || -z "$NETLIST_CONCAT" || -z "$RUN_DIR" ]]; then
    echo "error: --gds, --topcell, --netlist, --netlist-concat and --run-dir are required" >&2
    exit 1
fi

mkdir -p "$RUN_DIR"

PDK_TECH="${PDK_ROOT}/${PDK}/libs.tech"

case "$PDK" in
    ihp-sg13g2)
        KLAYOUT_HOME= python3 "${PDK_TECH}/klayout/tech/lvs/run_lvs.py" \
            --layout  "$GDS" \
            --topcell "$TOPCELL" \
            --netlist "$NETLIST_CONCAT" \
            --run_dir "$RUN_DIR" \
            --ignore_top_ports_mismatch
        ;;

    sky130A|sky130B)
        # KLayout's SPICE reader does not handle the Spectre-style '/' separator
        # that some PDK CDL cells use (e.g. sky130_fd_sc_hd__macro_sparecell).
        # Strip ' / ' before the subcircuit name to normalise to plain SPICE.
        NETLIST_CLEAN=$(mktemp --suffix=.cdl)
        python3 "$(dirname "$0")/preprocess_sky130_cdl.py" "$NETLIST" "$NETLIST_CLEAN"
        # run_lvs.py constructs ${PDK_ROOT}/${PDK}/sky130.lvs; override so it
        # resolves to the actual script inside libs.tech/klayout/lvs/.
        PDK_ROOT="${PDK_TECH}/klayout/lvs" PDK="" KLAYOUT_HOME= \
            python3 "${PDK_TECH}/klayout/lvs/run_lvs.py" \
            --design="$GDS" \
            --net="$NETLIST_CLEAN" \
            --report="${RUN_DIR}/${TOPCELL}" \
            --thr="$(nproc)" \
            --set_schematic_simplify \
            --set_verbose
        rm -f "$NETLIST_CLEAN"
        ;;

    gf180mcuD)
        KLAYOUT_HOME= python3 "${PDK_TECH}/klayout/tech/lvs/run_lvs.py" \
            --layout="$GDS" \
            --topcell="$TOPCELL" \
            --netlist="$NETLIST" \
            --run_dir="$RUN_DIR" \
            --variant=C \
            --thr="$(nproc)" \
            --schematic_simplify \
            --verbose
        ;;

    *)
        echo "error: unsupported PDK '${PDK}'" >&2
        echo "       supported: ihp-sg13g2, sky130a, sky130b, gf180mcu" >&2
        exit 1
        ;;
esac
