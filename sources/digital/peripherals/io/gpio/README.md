<!--
SPDX-FileCopyrightText: 2026 aesc silicon
SPDX-License-Identifier: CERN-OHL-W-2.0
-->

# GPIO IP Core

General-purpose I/O controller with per-pin direction control, input
synchronisation, and a four-channel interrupt controller (high-level,
low-level, rising-edge, falling-edge).

See [`doc/gpio.md`](doc/gpio.md) for the full documentation including the
register map, port descriptions, and integration notes.

## Variants

| Macro          | Interface | Width |
|----------------|-----------|-------|
| `gpio_apb_32b` | APB3      | 32    |
| `gpio_tl_32b`  | TileLink  | 32    |
| `gpio_wb_32b`  | Wishbone  | 32    |

## PDK Support

| PDK          | Flow   |
|--------------|--------|
| `ihp-sg13g2` | ORFS   |
| `sky130A`    | ORFS   |
| `gf180mcuD`  | ORFS   |

## License

SPDX-License-Identifier: CERN-OHL-W-2.0
