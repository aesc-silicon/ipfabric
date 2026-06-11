# SPDX-FileCopyrightText: 2026 aesc silicon
#
# SPDX-License-Identifier: CERN-OHL-W-2.0

# Metal3 (HORIZONTAL) → left/right edge pins; Y positions from DB track grid
# Metal4 (VERTICAL)   → top edge pins;        X positions from DB track grid
#
# Left edge  — layout bottom→top:
#   d_payload_data[0..31] (7-track) | reset | clk | a_payload_data[0..31] (7-track)
#   | Channel A ctrl+addr (3-track) | Channel D ctrl (3-track)
#   clk lands at track 305 (y ≈ 171 µm)
#
#   Data buses use 7-track spacing for signal integrity.
#   Control/address signals use 3-track spacing to fit within the die height.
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
# Pin length must satisfy the minimum metal area rule: area = width × length.
# Use max(pitch, minArea / minWidth) so the pin rectangle is always DRC-clean.
set m3_pitch   [expr {double([$m3_layer getPitch]) / $::dbu}]
set m3_minarea [$m3_layer getArea]
set ::m3_pin_len [expr {max($m3_pitch, $m3_minarea / $::m3_pin_sz)}]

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

# ── Left edge — clk/reset at die vertical centre ─────────────────────────────
#
#  Data buses: 7-track spacing
#  Track   73..290  d_payload_data[0..31]   (below clk)
#  Track  297       reset
#  Track  305       clk                     (y ≈ 171 µm)
#  Track  312..529  a_payload_data[0..31]   (above clk)
#
#  Control/address: 3-track spacing
#  Track  536..539  Channel A handshake     (a_valid, a_ready)
#  Track  542..548  a_payload_opcode[0..2]
#  Track  551..557  a_payload_param[0..2]
#  Track  560..569  a_payload_source[0..3]
#  Track  572..605  a_payload_address[0..11]
#  Track  608..614  a_payload_size[0..2]
#  Track  617..626  a_payload_mask[0..3]
#  Track  629       a_payload_corrupt
#  Track  632..635  Channel D handshake     (d_valid, d_ready)
#  Track  638..644  d_payload_opcode[0..2]
#  Track  647..653  d_payload_param[0..2]
#  Track  656..665  d_payload_source[0..3]
#  Track  668..674  d_payload_size[0..2]
#  Track  677       d_payload_denied
#  Track  680       d_payload_corrupt

# d_payload_data[0..31]  (tracks 73..290, 7-track spacing)
for {set i 0} {$i < 32} {incr i} {
    place_left "io_bus_d_payload_data\[$i\]" [expr {73 + $i * 7}]
}

# reset / clk
place_left reset 297
place_left clk   305

# a_payload_data[0..31]  (tracks 312..529, 7-track spacing)
for {set i 0} {$i < 32} {incr i} {
    place_left "io_bus_a_payload_data\[$i\]" [expr {312 + $i * 7}]
}

# Channel A handshake  (tracks 536..539)
place_left io_bus_a_valid 536
place_left io_bus_a_ready 539

# a_payload_opcode[0..2]  (tracks 542..548)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_a_payload_opcode\[$i\]" [expr {542 + $i * 3}]
}

# a_payload_param[0..2]  (tracks 551..557)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_a_payload_param\[$i\]" [expr {551 + $i * 3}]
}

# a_payload_source[0..3]  (tracks 560..569)
for {set i 0} {$i < 4} {incr i} {
    place_left "io_bus_a_payload_source\[$i\]" [expr {560 + $i * 3}]
}

# a_payload_address[0..11]  (tracks 572..605)
for {set i 0} {$i < 12} {incr i} {
    place_left "io_bus_a_payload_address\[$i\]" [expr {572 + $i * 3}]
}

# a_payload_size[0..2]  (tracks 608..614)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_a_payload_size\[$i\]" [expr {608 + $i * 3}]
}

# a_payload_mask[0..3]  (tracks 617..626)
for {set i 0} {$i < 4} {incr i} {
    place_left "io_bus_a_payload_mask\[$i\]" [expr {617 + $i * 3}]
}

# a_payload_corrupt  (track 629)
place_left io_bus_a_payload_corrupt 629

# Channel D handshake  (tracks 632..635)
place_left io_bus_d_valid 632
place_left io_bus_d_ready 635

# d_payload_opcode[0..2]  (tracks 638..644)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_d_payload_opcode\[$i\]" [expr {638 + $i * 3}]
}

# d_payload_param[0..2]  (tracks 647..653)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_d_payload_param\[$i\]" [expr {647 + $i * 3}]
}

# d_payload_source[0..3]  (tracks 656..665)
for {set i 0} {$i < 4} {incr i} {
    place_left "io_bus_d_payload_source\[$i\]" [expr {656 + $i * 3}]
}

# d_payload_size[0..2]  (tracks 668..674)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_d_payload_size\[$i\]" [expr {668 + $i * 3}]
}

# d_payload_denied  (track 677)
place_left io_bus_d_payload_denied 677

# d_payload_corrupt  (track 680)
place_left io_bus_d_payload_corrupt 680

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
