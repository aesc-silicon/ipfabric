# SPDX-FileCopyrightText: 2026 aesc silicon
#
# SPDX-License-Identifier: CERN-OHL-W-2.0

# met2 (HORIZONTAL) → left/right edge pins; Y positions from DB track grid
# met3 (VERTICAL)   → top edge pins;        X positions from DB track grid
#
# Left edge  — layout bottom→top:
#   d_payload_data[0..31] (4-track) | reset | clk | a_payload_data[0..31] (4-track)
#   | Channel A ctrl+addr (1-track) | Channel D ctrl (1-track)
#   clk lands at track 222 ≈ die vertical centre (y ≈ 102 µm)
#
#   Data buses use 4-track spacing for signal integrity.
#   Control/address signals use 1-track spacing to fit within the 204 µm die height.
#   Pin length = met2 pitch (0.46 µm); center snaps to a mfg-grid-aligned routing track.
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
# Compute pin_len in integer DBU to avoid floating-point issues.
# Snap to next multiple of 2 × mfg_grid so that pin_len/2 (the center
# offset from the die edge) is also on the manufacturing grid — otherwise
# place_pin snaps the size up while the center stays off-grid (DRT-0416).
# Also ensures pin_len × minWidth ≥ minArea (DRC area rule).
set m2_pitch_dbu    [$m2_layer getPitch]
set m2_minwidth_dbu [$m2_layer getMinWidth]
# getArea already returns the min-area rule in dbu^2 (do not scale by dbu again).
set m2_minarea_dbu2 [expr {int([$m2_layer getArea] + 0.5)}]
set mfg_grid_dbu    [$tech getManufacturingGrid]
set snap_dbu        [expr {2 * $mfg_grid_dbu}]
set min_len_dbu     [expr {int(ceil(double($m2_minarea_dbu2) / $m2_minwidth_dbu))}]
set raw_len_dbu     [expr {max($m2_pitch_dbu, $min_len_dbu)}]
set m2_len_dbu      [expr {int(ceil(double($raw_len_dbu) / $snap_dbu)) * $snap_dbu}]
set ::m2_pin_len    [expr {double($m2_len_dbu) / $::dbu}]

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

# ── Left edge — clk/reset at die vertical centre ─────────────────────────────
#
#  Data buses: 4-track spacing
#  Track   90..214  d_payload_data[0..31]   (below centre)
#  Track  218       reset
#  Track  222       clk                     (≈ die centre y = 102 µm)
#  Track  226..350  a_payload_data[0..31]   (above centre)
#
#  Control/address: 1-track spacing
#  Track  354..355  Channel A handshake     (a_valid, a_ready)
#  Track  356..358  a_payload_opcode[0..2]
#  Track  359..361  a_payload_param[0..2]
#  Track  362..365  a_payload_source[0..3]
#  Track  366..377  a_payload_address[0..11]
#  Track  378..380  a_payload_size[0..2]
#  Track  381..384  a_payload_mask[0..3]
#  Track  385       a_payload_corrupt
#  Track  386..387  Channel D handshake     (d_valid, d_ready)
#  Track  388..390  d_payload_opcode[0..2]
#  Track  391..393  d_payload_param[0..2]
#  Track  394..397  d_payload_source[0..3]
#  Track  398..400  d_payload_size[0..2]
#  Track  401       d_payload_denied
#  Track  402       d_payload_corrupt

# d_payload_data[0..31]  (tracks 90..214, 4-track spacing)
for {set i 0} {$i < 32} {incr i} {
    place_left "io_bus_d_payload_data\[$i\]" [expr {90 + $i * 4}]
}

# reset / clk at centre
place_left reset 218
place_left clk   222

# a_payload_data[0..31]  (tracks 226..350, 4-track spacing)
for {set i 0} {$i < 32} {incr i} {
    place_left "io_bus_a_payload_data\[$i\]" [expr {226 + $i * 4}]
}

# Channel A handshake  (tracks 354..355)
place_left io_bus_a_valid 354
place_left io_bus_a_ready 355

# a_payload_opcode[0..2]  (tracks 356..358)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_a_payload_opcode\[$i\]" [expr {356 + $i}]
}

# a_payload_param[0..2]  (tracks 359..361)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_a_payload_param\[$i\]" [expr {359 + $i}]
}

# a_payload_source[0..3]  (tracks 362..365)
for {set i 0} {$i < 4} {incr i} {
    place_left "io_bus_a_payload_source\[$i\]" [expr {362 + $i}]
}

# a_payload_address[0..11]  (tracks 366..377)
for {set i 0} {$i < 12} {incr i} {
    place_left "io_bus_a_payload_address\[$i\]" [expr {366 + $i}]
}

# a_payload_size[0..2]  (tracks 378..380)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_a_payload_size\[$i\]" [expr {378 + $i}]
}

# a_payload_mask[0..3]  (tracks 381..384)
for {set i 0} {$i < 4} {incr i} {
    place_left "io_bus_a_payload_mask\[$i\]" [expr {381 + $i}]
}

# a_payload_corrupt  (track 385)
place_left io_bus_a_payload_corrupt 385

# Channel D handshake  (tracks 386..387)
place_left io_bus_d_valid 386
place_left io_bus_d_ready 387

# d_payload_opcode[0..2]  (tracks 388..390)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_d_payload_opcode\[$i\]" [expr {388 + $i}]
}

# d_payload_param[0..2]  (tracks 391..393)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_d_payload_param\[$i\]" [expr {391 + $i}]
}

# d_payload_source[0..3]  (tracks 394..397)
for {set i 0} {$i < 4} {incr i} {
    place_left "io_bus_d_payload_source\[$i\]" [expr {394 + $i}]
}

# d_payload_size[0..2]  (tracks 398..400)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_d_payload_size\[$i\]" [expr {398 + $i}]
}

# d_payload_denied  (track 401)
place_left io_bus_d_payload_denied 401

# d_payload_corrupt  (track 402)
place_left io_bus_d_payload_corrupt 402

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
