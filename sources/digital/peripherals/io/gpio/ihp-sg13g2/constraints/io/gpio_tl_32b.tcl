# SPDX-FileCopyrightText: 2026 aesc silicon
#
# SPDX-License-Identifier: CERN-OHL-W-2.0

# Metal2 (HORIZONTAL) → left/right edge pins; Y positions from DB track grid
# Metal3 (VERTICAL)   → top edge pins;        X positions from DB track grid
#
# Left edge  — layout bottom→top:
#   d_payload_data[0..31] (7-track) | reset | clk | a_payload_data[0..31] (7-track)
#   | Channel A ctrl+addr (3-track) | Channel D ctrl (3-track)
#   Shifted 30 µm (71 tracks) downward vs APB/WB to centre the full left-edge
#   pin block on the die height (midpoint ≈ track 411 ≈ 172 µm = die centre).
#   clk lands at track 339 (y ≈ 142 µm).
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

# Metal2 — horizontal layer → left/right edge pins
set m2_layer    [$tech findLayer "Metal2"]
set ::m2_y_all  [[$block findTrackGrid $m2_layer] getGridY]
set ::m2_pin_sz [expr {double([$m2_layer getMinWidth]) / $::dbu}]
# Pin length must satisfy the minimum metal area rule: area = width × length.
# Use max(pitch, minArea / minWidth) so the pin rectangle is always DRC-clean.
set m2_pitch   [expr {double([$m2_layer getPitch]) / $::dbu}]
# getArea returns the min-area rule in dbu^2; convert to um^2 before use.
set m2_minarea [expr {double([$m2_layer getArea]) / ($::dbu * $::dbu)}]
set ::m2_pin_len [expr {max($m2_pitch, $m2_minarea / $::m2_pin_sz)}]

# Metal3 — vertical layer → top edge pins
set m3_layer    [$tech findLayer "Metal3"]
set ::m3_x_all  [[$block findTrackGrid $m3_layer] getGridX]
set ::m3_pin_sz [expr {double([$m3_layer getMinWidth]) / $::dbu}]
set ::m3_pin_len [expr {double([$m3_layer getPitch]) / $::dbu}]

# Y coordinate of the Nth Metal2 track (1-based)
proc m2_y {n} {
    return [expr {double([lindex $::m2_y_all [expr {$n - 1}]]) / $::dbu}]
}

# X coordinate of the Nth Metal3 track (1-based)
proc m3_x {n} {
    return [expr {double([lindex $::m3_x_all [expr {$n - 1}]]) / $::dbu}]
}

# Place a pin on the left die edge, extending inward by pin_len
proc place_left {pin_name track} {
    place_pin -pin_name $pin_name \
              -layer    Metal2 \
              -location [list [expr {$::x_left + $::m2_pin_len / 2}] [m2_y $track]] \
              -pin_size [list $::m2_pin_len $::m2_pin_sz]
}

# Place a pin on the right die edge, extending inward by pin_len
proc place_right {pin_name track} {
    place_pin -pin_name $pin_name \
              -layer    Metal2 \
              -location [list [expr {$::x_right - $::m2_pin_len / 2}] [m2_y $track]] \
              -pin_size [list $::m2_pin_len $::m2_pin_sz]
}

# Metal3 X track closest to die horizontal centre (for io_interrupt)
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
#  Data buses: 7-track spacing
#  Track  108..325  d_payload_data[0..31]   (below clk)
#  Track  332       reset
#  Track  339       clk                     (y ≈ 142 µm)
#  Track  346..563  a_payload_data[0..31]   (above clk)
#
#  Control/address: 3-track spacing
#  Track  570..573  Channel A handshake     (a_valid, a_ready)
#  Track  576..582  a_payload_opcode[0..2]
#  Track  585..591  a_payload_param[0..2]
#  Track  594..603  a_payload_source[0..3]
#  Track  606..639  a_payload_address[0..11]
#  Track  642..648  a_payload_size[0..2]
#  Track  651..660  a_payload_mask[0..3]
#  Track  663       a_payload_corrupt
#  Track  666..669  Channel D handshake     (d_valid, d_ready)
#  Track  672..678  d_payload_opcode[0..2]
#  Track  681..687  d_payload_param[0..2]
#  Track  690..699  d_payload_source[0..3]
#  Track  702..708  d_payload_size[0..2]
#  Track  711       d_payload_denied
#  Track  714       d_payload_corrupt

# d_payload_data[0..31]  (tracks 108..325, 7-track spacing)
for {set i 0} {$i < 32} {incr i} {
    place_left "io_bus_d_payload_data\[$i\]" [expr {108 + $i * 7}]
}

# reset / clk
place_left reset 332
place_left clk   339

# a_payload_data[0..31]  (tracks 346..563, 7-track spacing)
for {set i 0} {$i < 32} {incr i} {
    place_left "io_bus_a_payload_data\[$i\]" [expr {346 + $i * 7}]
}

# Channel A handshake  (tracks 570..573)
place_left io_bus_a_valid 570
place_left io_bus_a_ready 573

# a_payload_opcode[0..2]  (tracks 576..582)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_a_payload_opcode\[$i\]" [expr {576 + $i * 3}]
}

# a_payload_param[0..2]  (tracks 585..591)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_a_payload_param\[$i\]" [expr {585 + $i * 3}]
}

# a_payload_source[0..3]  (tracks 594..603)
for {set i 0} {$i < 4} {incr i} {
    place_left "io_bus_a_payload_source\[$i\]" [expr {594 + $i * 3}]
}

# a_payload_address[0..11]  (tracks 606..639)
for {set i 0} {$i < 12} {incr i} {
    place_left "io_bus_a_payload_address\[$i\]" [expr {606 + $i * 3}]
}

# a_payload_size[0..2]  (tracks 642..648)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_a_payload_size\[$i\]" [expr {642 + $i * 3}]
}

# a_payload_mask[0..3]  (tracks 651..660)
for {set i 0} {$i < 4} {incr i} {
    place_left "io_bus_a_payload_mask\[$i\]" [expr {651 + $i * 3}]
}

# a_payload_corrupt  (track 663)
place_left io_bus_a_payload_corrupt 663

# Channel D handshake  (tracks 666..669)
place_left io_bus_d_valid 666
place_left io_bus_d_ready 669

# d_payload_opcode[0..2]  (tracks 672..678)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_d_payload_opcode\[$i\]" [expr {672 + $i * 3}]
}

# d_payload_param[0..2]  (tracks 681..687)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_d_payload_param\[$i\]" [expr {681 + $i * 3}]
}

# d_payload_source[0..3]  (tracks 690..699)
for {set i 0} {$i < 4} {incr i} {
    place_left "io_bus_d_payload_source\[$i\]" [expr {690 + $i * 3}]
}

# d_payload_size[0..2]  (tracks 702..708)
for {set i 0} {$i < 3} {incr i} {
    place_left "io_bus_d_payload_size\[$i\]" [expr {702 + $i * 3}]
}

# d_payload_denied  (track 711)
place_left io_bus_d_payload_denied 711

# d_payload_corrupt  (track 714)
place_left io_bus_d_payload_corrupt 714

# ── Right edge — 7-track spacing, 14-track gaps between groups ───────────────
#
#  Track   71..288  io_gpio_pins_read[0..31]
#  Track  302..519  io_gpio_pins_write[0..31]
#  Track  533..750  io_gpio_pins_writeEnable[0..31]

# io_gpio_pins_read[0..31]  (tracks 71..288)
for {set i 0} {$i < 32} {incr i} {
    place_right "io_gpio_pins_read\[$i\]" [expr {71 + $i * 7}]
}

# io_gpio_pins_write[0..31]  (tracks 302..519)
for {set i 0} {$i < 32} {incr i} {
    place_right "io_gpio_pins_write\[$i\]" [expr {302 + $i * 7}]
}

# io_gpio_pins_writeEnable[0..31]  (tracks 533..750)
for {set i 0} {$i < 32} {incr i} {
    place_right "io_gpio_pins_writeEnable\[$i\]" [expr {533 + $i * 7}]
}

# ── Top edge — Metal3, track nearest to die centre ───────────────────────────
place_pin -pin_name io_interrupt \
          -layer    Metal3 \
          -location [list $intr_x [expr {$::y_top - $::m3_pin_len / 2}]] \
          -pin_size [list $::m3_pin_sz $::m3_pin_len]
