# SPDX-FileCopyrightText: 2026 aesc silicon
#
# SPDX-License-Identifier: CERN-OHL-W-2.0

export DESIGN_NAME=gpio_apb_32b
export DESIGN_NICKNAME=gpio_apb_32b
export PLATFORM=sky130hd
export VERILOG_FILES=${IP_ROOT}/rtl/verilog/gpio_apb_32b.v
export DIE_AREA = 0.0 0.0 171.12 204.00
export CORE_AREA = 11.50 10.88 159.62 193.12
export LEC_CHECK = 0
export MAX_ROUTING_LAYER = met4
export PLACE_DENSITY = 0.80
export CORNERS = slow typ fast
export SDC_FILE=${IP_ROOT}/${PDK}/constraints/sdc/gpio_x_x.sdc
export PDN_TCL=${IP_ROOT}/${PDK}/constraints/pdn/gpio_x_32b.tcl
export IO_CONSTRAINTS=${IP_ROOT}/${PDK}/constraints/io/gpio_apb_32b.tcl
export TECH_LEF = $(PDK_ROOT)/${PDK}/libs.ref/sky130_fd_sc_hd/techlef/sky130_fd_sc_hd__nom.tlef
export SC_LEF = $(PDK_ROOT)/${PDK}/libs.ref/sky130_fd_sc_hd/lef/sky130_fd_sc_hd.lef
export TYP_LIB_FILES = $(PDK_ROOT)/${PDK}/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
export SLOW_LIB_FILES = $(PDK_ROOT)/${PDK}/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__ss_100C_1v60.lib
export FAST_LIB_FILES = $(PDK_ROOT)/${PDK}/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__ff_n40C_1v95.lib
export TYP_LIB_FILES += $(ADDITIONAL_LIBS)
export SLOW_LIB_FILES += $(ADDITIONAL_SLOW_LIBS)
export FAST_LIB_FILES += $(ADDITIONAL_FAST_LIBS)
export GDS_FILES = $(PDK_ROOT)/${PDK}/libs.ref/sky130_fd_sc_hd/gds/sky130_fd_sc_hd.gds
export GDS_FILES += $(ADDITIONAL_GDS)
