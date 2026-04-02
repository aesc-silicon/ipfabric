# SPDX-FileCopyrightText: 2026 aesc silicon
#
# SPDX-License-Identifier: CERN-OHL-W-2.0

export DESIGN_NAME=gpio_apb_32b
export DESIGN_NICKNAME=gpio_apb_32b
export PLATFORM=gf180
export VERILOG_FILES=${IP_ROOT}/rtl/verilog/gpio_apb_32b.v
export DIE_AREA = 0.0 0.0 262.08 426.16
export CORE_AREA = 11.20 11.76 250.88 414.96
export LEC_CHECK = 0
export MAX_ROUTING_LAYER = Metal4
export PLACE_DENSITY = 0.80
export CORNERS = WC TT BC
export SDC_FILE=${IP_ROOT}/${PDK}/constraints/sdc/gpio_x_x.sdc
export PDN_TCL=${IP_ROOT}/${PDK}/constraints/pdn/gpio_x_32b.tcl
export IO_CONSTRAINTS=${IP_ROOT}/${PDK}/constraints/io/gpio_apb_32b.tcl
export CDL_FILE = $(PDK_ROOT)/${PDK}/libs.ref/gf180mcu_fd_sc_mcu7t5v0/cdl/gf180mcu_fd_sc_mcu7t5v0.cdl
export TRACK_OPTION = 7t
export TECH_LEF = $(PDK_ROOT)/${PDK}/libs.ref/gf180mcu_fd_sc_mcu7t5v0/techlef/gf180mcu_fd_sc_mcu7t5v0__nom.tlef
export SC_LEF = $(PDK_ROOT)/${PDK}/libs.ref/gf180mcu_fd_sc_mcu7t5v0/lef/gf180mcu_fd_sc_mcu7t5v0.lef
export BC_LIB_FILES = $(PDK_ROOT)/${PDK}/libs.ref/gf180mcu_fd_sc_mcu7t5v0/lib/gf180mcu_fd_sc_mcu7t5v0__ff_n40C_5v50.lib
export WC_LIB_FILES = $(PDK_ROOT)/${PDK}/libs.ref/gf180mcu_fd_sc_mcu7t5v0/lib/gf180mcu_fd_sc_mcu7t5v0__ss_125C_4v50.lib
export TT_LIB_FILES = $(PDK_ROOT)/${PDK}/libs.ref/gf180mcu_fd_sc_mcu7t5v0/lib/gf180mcu_fd_sc_mcu7t5v0__tt_025C_5v00.lib
export TT_LIB_FILES += $(ADDITIONAL_LIBS)
export WC_LIB_FILES += $(ADDITIONAL_SLOW_LIBS)
export BC_LIB_FILES += $(ADDITIONAL_FAST_LIBS)
export GDS_FILES = $(PDK_ROOT)/${PDK}/libs.ref/gf180mcu_fd_sc_mcu7t5v0/gds/gf180mcu_fd_sc_mcu7t5v0.gds
export GDS_FILES += $(ADDITIONAL_GDS)
