# SPDX-FileCopyrightText: 2026 aesc silicon
#
# SPDX-License-Identifier: CERN-OHL-W-2.0

create_clock [get_ports clk] -name clk -period 20.0 -waveform {0 10.0}
set_ideal_network [get_ports clk]
set_clock_uncertainty 0.15 [get_clocks clk]
set_clock_transition 0.25 [get_clocks clk]
set input_delay_value_clock 4.0
set output_delay_value_clock 4.0
set clk_indx_clock [lsearch [all_inputs] [get_port clk]]
set all_inputs_wo_clk_rst_clock [lreplace [all_inputs] $clk_indx_clock $clk_indx_clock ""]
set_input_delay $input_delay_value_clock -clock [get_clocks clk] $all_inputs_wo_clk_rst_clock
set_output_delay $output_delay_value_clock -clock [get_clocks clk] [all_outputs]

set_timing_derate -early 0.95
set_timing_derate -late 1.05
