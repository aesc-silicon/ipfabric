#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 aesc silicon
# SPDX-License-Identifier: CERN-OHL-W-2.0
#
# Preprocess a sky130 CDL netlist before KLayout LVS:
#
# 1. Join SPICE continuation lines (lines starting with '+') so that each
#    subcircuit instantiation is on a single logical line.  This is needed
#    before applying token-level substitutions.
#
# 2. Strip the Spectre-style ' / SUBCKTNAME' separator used by some PDK
#    cells (e.g. sky130_fd_sc_hd__macro_sparecell).
#
# 3. Remove the VNB and VPB well-bias arguments from sky130_fd_sc_hd__*
#    instantiations.  OpenROAD's write_cdl includes these pg_pins (they are
#    always VSS and VDD respectively) but the GDS only exposes VPWR and VGND
#    as external pins, causing a port-count mismatch in KLayout LVS.
#
# Usage: preprocess_sky130_cdl.py <input.cdl> <output.cdl>

import re
import sys


def join_continuations(lines):
    """Merge SPICE '+' continuation lines into their parent line."""
    result = []
    for line in lines:
        if line.startswith('+') and result:
            result[-1] = result[-1].rstrip('\n') + ' ' + line[1:].lstrip()
        else:
            result.append(line)
    return result


def strip_spectre_separator(line):
    """Remove ' / SUBCKTNAME' Spectre-style separator."""
    return re.sub(r' / ([A-Za-z])', r' \1', line)


def strip_vnb_vpb(line):
    """Remove VNB and VPB pg_pin arguments from sky130_fd_sc_hd instantiations.

    The ORFS CDL always connects VNB to the same net as VGND (VSS) and VPB
    to the same net as VPWR (VDD), producing the fixed sequence
    'VSS VSS VDD VDD' for (VGND, VNB, VPB, VPWR).  Collapsing that to
    'VSS VDD' removes exactly the two extra ports.
    """
    if not re.search(r'sky130_fd_sc_hd__', line, re.IGNORECASE):
        return line
    return re.sub(r' VSS VSS VDD VDD\b', ' VSS VDD', line)


def main():
    if len(sys.argv) != 3:
        print(f"Usage: {sys.argv[0]} <input.cdl> <output.cdl>", file=sys.stderr)
        sys.exit(1)

    with open(sys.argv[1], encoding='utf-8') as fh:
        lines = fh.readlines()

    lines = join_continuations(lines)
    lines = [strip_vnb_vpb(strip_spectre_separator(l)) for l in lines]

    with open(sys.argv[2], 'w', encoding='utf-8') as fh:
        fh.writelines(lines)


if __name__ == '__main__':
    main()
