# SPDX-FileCopyrightText: 2026 aesc silicon
#
# SPDX-License-Identifier: CERN-OHL-W-2.0

# met2 (HORIZONTAL) → left/right edge pins; Y positions from DB track grid
# met3 (VERTICAL)   → top edge pins;        X positions from DB track grid
#
# Left edge  — 4-track spacing (≈1.84 µm), layout bottom→top:
#   PRDATA[0..31] | reset | clk | PWDATA[0..31] | ctrl | PADDR[0..11]
#   clk lands at track 222 ≈ die vertical centre (y ≈ 102 µm)
#
# Right edge — 4-track spacing, 7-track gaps between the three GPIO groups
#
# All shared state uses the :: namespace so procs reach it regardless of the
# scope in which OpenROAD sources this file.

set block [ord::get_db_block]
set die   [$block getDieArea]
set tech  [ord::get_db_tech]
set ::dbu [$tech getDbUnitsPerMicron]

set ::x_left  [expr {double([$die xMin]) / $::dbu}]
set ::x_right [expr {double([$die xMax]) / $::dbu}]
set ::y_top   [expr {double([$die yMax]) / $::dbu}]

# met2 — horizontal layer → left/right edge pins
set m2_layer    [$tech findLayer "met2"]
set ::m2_y_all  [[$block findTrackGrid $m2_layer] getGridY]
set ::m2_pin_sz [expr {double([$m2_layer getMinWidth]) / $::dbu}]
set ::m2_pin_len [expr {double([$m2_layer getPitch]) / $::dbu}]

# met3 — vertical layer → top edge pins
set m3_layer    [$tech findLayer "met3"]
set ::m3_x_all  [[$block findTrackGrid $m3_layer] getGridX]
set ::m3_pin_sz [expr {double([$m3_layer getMinWidth]) / $::dbu}]
set ::m3_pin_len [expr {double([$m3_layer getPitch]) / $::dbu}]

# Y coordinate of the Nth met2 track (1-based)
proc m2_y {n} {
    return [expr {double([lindex $::m2_y_all [expr {$n - 1}]]) / $::dbu}]
}

# X coordinate of the Nth met3 track (1-based)
proc m3_x {n} {
    return [expr {double([lindex $::m3_x_all [expr {$n - 1}]]) / $::dbu}]
}

# Place a pin on the left die edge, extending inward by pin_len
proc place_left {pin_name track} {
    place_pin -pin_name $pin_name \
              -layer    met2 \
              -location [list [expr {$::x_left + $::m2_pin_len / 2}] [m2_y $track]] \
              -pin_size [list $::m2_pin_len $::m2_pin_sz]
}

# Place a pin on the right die edge, extending inward by pin_len
proc place_right {pin_name track} {
    place_pin -pin_name $pin_name \
              -layer    met2 \
              -location [list [expr {$::x_right - $::m2_pin_len / 2}] [m2_y $track]] \
              -pin_size [list $::m2_pin_len $::m2_pin_sz]
}

# met3 X track closest to die horizontal centre (for io_interrupt)
set cx [expr {([$die xMin] + [$die xMax]) / 2}]
set intr_i 0
set intr_d [expr {abs([lindex $::m3_x_all 0] - $cx)}]
for {set i 1} {$i < [llength $::m3_x_all]} {incr i} {
    set d [expr {abs([lindex $::m3_x_all $i] - $cx)}]
    if {$d < $intr_d} { set intr_d $d; set intr_i $i }
}
set intr_x [expr {double([lindex $::m3_x_all $intr_i]) / $::dbu}]

# ── Left edge — 4-track spacing, clk/reset at die vertical centre ─────────────
#
#  Track   90..214  PRDATA[0..31]   (below centre)
#  Track  218       reset
#  Track  222       clk             (≈ die centre y = 102 µm)
#  Track  226..350  PWDATA[0..31]   (above centre)
#  Track  354..370  ctrl (5 pins)
#  Track  374..418  PADDR[0..11]

# PRDATA[0..31]  (tracks 90..214)
for {set i 0} {$i < 32} {incr i} {
    place_left "io_bus_PRDATA\[$i\]" [expr {90 + $i * 4}]
}

# reset / clk at centre
place_left reset 218
place_left clk   222

# PWDATA[0..31]  (tracks 226..350)
for {set i 0} {$i < 32} {incr i} {
    place_left "io_bus_PWDATA\[$i\]" [expr {226 + $i * 4}]
}

# control signals  (tracks 354..370)
place_left io_bus_PSEL      354
place_left io_bus_PENABLE   358
place_left io_bus_PWRITE    362
place_left io_bus_PREADY    366
place_left io_bus_PSLVERROR 370

# PADDR[0..11]  (tracks 374..418)
for {set i 0} {$i < 12} {incr i} {
    place_left "io_bus_PADDR\[$i\]" [expr {374 + $i * 4}]
}

# ── Right edge — 4-track spacing, 7-track gaps between groups ────────────────
#
#  Track   28..152  io_gpio_pins_read[0..31]
#  Track  159..283  io_gpio_pins_write[0..31]
#  Track  290..414  io_gpio_pins_writeEnable[0..31]

# io_gpio_pins_read[0..31]  (tracks 28..152)
for {set i 0} {$i < 32} {incr i} {
    place_right "io_gpio_pins_read\[$i\]" [expr {28 + $i * 4}]
}

# io_gpio_pins_write[0..31]  (tracks 159..283)
for {set i 0} {$i < 32} {incr i} {
    place_right "io_gpio_pins_write\[$i\]" [expr {159 + $i * 4}]
}

# io_gpio_pins_writeEnable[0..31]  (tracks 290..414)
for {set i 0} {$i < 32} {incr i} {
    place_right "io_gpio_pins_writeEnable\[$i\]" [expr {290 + $i * 4}]
}

# ── Top edge — met3, track nearest to die centre ──────────────────────────────
place_pin -pin_name io_interrupt \
          -layer    met3 \
          -location [list $intr_x [expr {$::y_top - $::m3_pin_len / 2}]] \
          -pin_size [list $::m3_pin_sz $::m3_pin_len]
