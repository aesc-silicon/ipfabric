# SPDX-FileCopyrightText: 2026 aesc silicon
#
# SPDX-License-Identifier: CERN-OHL-W-2.0

export DESIGN_NAME=gpio_wb_32b
export DESIGN_NICKNAME=gpio_wb_32b
export PLATFORM=ihp-sg13g2
export VERILOG_FILES=${IP_ROOT}/rtl/verilog/gpio_wb_32b.v
export DIE_AREA = 0.0 0.0 161.28 343.98
export CORE_AREA = 11.52 11.34 149.76 332.64
export LEC_CHECK = 0
export MAX_ROUTING_LAYER = Metal5
export PLACE_DENSITY = 0.80
export MAX_REPAIR_ANTENNAS_ITER_DRT = 10
export CORNERS = slow typ fast
export SDC_FILE=${IP_ROOT}/${PDK}/constraints/sdc/gpio_x_x.sdc
export PDN_TCL=${IP_ROOT}/${PDK}/constraints/pdn/gpio_x_32b.tcl
export IO_CONSTRAINTS=${IP_ROOT}/${PDK}/constraints/io/gpio_wb_32b.tcl
export KLAYOUT_LVS_FILE = $(PDK_ROOT)/ihp-sg13g2/libs.tech/klayout/tech/lvs/sg13g2.lvs
export LOAD_ADDITIONAL_FILES = 0
export TECH_LEF = $(PDK_ROOT)/ihp-sg13g2/libs.ref/sg13g2_stdcell/lef/sg13g2_tech.lef
export SC_LEF = $(PDK_ROOT)/ihp-sg13g2/libs.ref/sg13g2_stdcell/lef/sg13g2_stdcell.lef
export TYP_LIB_FILES = $(PDK_ROOT)/ihp-sg13g2/libs.ref/sg13g2_stdcell/lib/sg13g2_stdcell_typ_1p20V_25C.lib
export SLOW_LIB_FILES = $(PDK_ROOT)/ihp-sg13g2/libs.ref/sg13g2_stdcell/lib/sg13g2_stdcell_slow_1p08V_125C.lib
export FAST_LIB_FILES = $(PDK_ROOT)/ihp-sg13g2/libs.ref/sg13g2_stdcell/lib/sg13g2_stdcell_fast_1p32V_m40C.lib
export TYP_LIB_FILES += $(ADDITIONAL_LIBS)
export SLOW_LIB_FILES += $(ADDITIONAL_SLOW_LIBS)
export FAST_LIB_FILES += $(ADDITIONAL_FAST_LIBS)
export GDS_FILES = $(PDK_ROOT)/ihp-sg13g2/libs.ref/sg13g2_stdcell/gds/sg13g2_stdcell.gds
export GDS_FILES += $(ADDITIONAL_GDS)
