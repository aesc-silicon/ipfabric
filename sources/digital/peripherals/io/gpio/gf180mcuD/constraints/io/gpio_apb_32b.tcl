# SPDX-FileCopyrightText: 2026 aesc silicon
#
# SPDX-License-Identifier: CERN-OHL-W-2.0

# Metal3 (HORIZONTAL) → left/right edge pins; Y positions from DB track grid
# Metal4 (VERTICAL)   → top edge pins;        X positions from DB track grid
#
# Left edge  — 7-track spacing (≈3.92 µm), layout bottom→top:
#   PRDATA[0..31] | reset | clk | PWDATA[0..31] | ctrl | PADDR[0..11]
#   clk lands at track 381 ≈ die vertical centre (y ≈ 213 µm)
#
# Right edge — 7-track spacing, 14-track gaps between the three GPIO groups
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

# Metal3 — horizontal layer → left/right edge pins
set m3_layer    [$tech findLayer "Metal3"]
set ::m3_y_all  [[$block findTrackGrid $m3_layer] getGridY]
set ::m3_pin_sz [expr {double([$m3_layer getMinWidth]) / $::dbu}]
set ::m3_pin_len [expr {double([$m3_layer getPitch]) / $::dbu}]

# Metal4 — vertical layer → top edge pins
set m4_layer    [$tech findLayer "Metal4"]
set ::m4_x_all  [[$block findTrackGrid $m4_layer] getGridX]
set ::m4_pin_sz [expr {double([$m4_layer getMinWidth]) / $::dbu}]
set ::m4_pin_len [expr {double([$m4_layer getPitch]) / $::dbu}]

# Y coordinate of the Nth Metal3 track (1-based)
proc m3_y {n} {
    return [expr {double([lindex $::m3_y_all [expr {$n - 1}]]) / $::dbu}]
}

# X coordinate of the Nth Metal4 track (1-based)
proc m4_x {n} {
    return [expr {double([lindex $::m4_x_all [expr {$n - 1}]]) / $::dbu}]
}

# Place a pin on the left die edge, extending inward by pin_len
proc place_left {pin_name track} {
    place_pin -pin_name $pin_name \
              -layer    Metal3 \
              -location [list [expr {$::x_left + $::m3_pin_len / 2}] [m3_y $track]] \
              -pin_size [list $::m3_pin_len $::m3_pin_sz]
}

# Place a pin on the right die edge, extending inward by pin_len
proc place_right {pin_name track} {
    place_pin -pin_name $pin_name \
              -layer    Metal3 \
              -location [list [expr {$::x_right - $::m3_pin_len / 2}] [m3_y $track]] \
              -pin_size [list $::m3_pin_len $::m3_pin_sz]
}

# Metal4 X track closest to die horizontal centre (for io_interrupt)
set cx [expr {([$die xMin] + [$die xMax]) / 2}]
set intr_i 0
set intr_d [expr {abs([lindex $::m4_x_all 0] - $cx)}]
for {set i 1} {$i < [llength $::m4_x_all]} {incr i} {
    set d [expr {abs([lindex $::m4_x_all $i] - $cx)}]
    if {$d < $intr_d} { set intr_d $d; set intr_i $i }
}
set intr_x [expr {double([lindex $::m4_x_all $intr_i]) / $::dbu}]

# ── Left edge — 7-track spacing, clk/reset at die vertical centre ────────────
#
#  Track  149..366  PRDATA[0..31]   (below centre)
#  Track  373       reset
#  Track  381       clk             (≈ die centre y = 213 µm)
#  Track  388..605  PWDATA[0..31]   (above centre)
#  Track  612..640  ctrl (5 pins)
#  Track  647..724  PADDR[0..11]

# PRDATA[0..31]  (tracks 149..366)
for {set i 0} {$i < 32} {incr i} {
    place_left "io_bus_PRDATA\[$i\]" [expr {149 + $i * 7}]
}

# reset / clk at centre
place_left reset 373
place_left clk   381

# PWDATA[0..31]  (tracks 388..605)
for {set i 0} {$i < 32} {incr i} {
    place_left "io_bus_PWDATA\[$i\]" [expr {388 + $i * 7}]
}

# control signals  (tracks 612..640)
place_left io_bus_PSEL      612
place_left io_bus_PENABLE   619
place_left io_bus_PWRITE    626
place_left io_bus_PREADY    633
place_left io_bus_PSLVERROR 640

# PADDR[0..11]  (tracks 647..724)
for {set i 0} {$i < 12} {incr i} {
    place_left "io_bus_PADDR\[$i\]" [expr {647 + $i * 7}]
}

# ── Right edge — 7-track spacing, 14-track gaps between groups ───────────────
#
#  Track   49..266  io_gpio_pins_read[0..31]
#  Track  280..497  io_gpio_pins_write[0..31]
#  Track  511..728  io_gpio_pins_writeEnable[0..31]

# io_gpio_pins_read[0..31]  (tracks 49..266)
for {set i 0} {$i < 32} {incr i} {
    place_right "io_gpio_pins_read\[$i\]" [expr {49 + $i * 7}]
}

# io_gpio_pins_write[0..31]  (tracks 280..497)
for {set i 0} {$i < 32} {incr i} {
    place_right "io_gpio_pins_write\[$i\]" [expr {280 + $i * 7}]
}

# io_gpio_pins_writeEnable[0..31]  (tracks 511..728)
for {set i 0} {$i < 32} {incr i} {
    place_right "io_gpio_pins_writeEnable\[$i\]" [expr {511 + $i * 7}]
}

# ── Top edge — Metal4, track nearest to die centre ───────────────────────────
place_pin -pin_name io_interrupt \
          -layer    Metal4 \
          -location [list $intr_x [expr {$::y_top - $::m4_pin_len / 2}]] \
          -pin_size [list $::m4_pin_sz $::m4_pin_len]
