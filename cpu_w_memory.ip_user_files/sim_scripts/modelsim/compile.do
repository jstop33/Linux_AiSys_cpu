vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/axi_lite_ipif_v3_0_4
vlib modelsim_lib/msim/lib_pkg_v1_0_3
vlib modelsim_lib/msim/lib_srl_fifo_v1_0_3
vlib modelsim_lib/msim/lib_cdc_v1_0_2
vlib modelsim_lib/msim/axi_uartlite_v2_0_33

vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap axi_lite_ipif_v3_0_4 modelsim_lib/msim/axi_lite_ipif_v3_0_4
vmap lib_pkg_v1_0_3 modelsim_lib/msim/lib_pkg_v1_0_3
vmap lib_srl_fifo_v1_0_3 modelsim_lib/msim/lib_srl_fifo_v1_0_3
vmap lib_cdc_v1_0_2 modelsim_lib/msim/lib_cdc_v1_0_2
vmap axi_uartlite_v2_0_33 modelsim_lib/msim/axi_uartlite_v2_0_33

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../CPU_axi" \
"../../../../CPU_axi/ALU.v" \
"../../../../CPU_axi/RF.v" \
"../../../../CPU_axi/cache.v" \
"../../../../CPU_axi/control_unit.v" \
"../../../../CPU_axi/cpu.v" \
"../../../../CPU_axi/cpu_top.v" \
"../../../../CPU_axi/datapath.v" \
"../../../../CPU_axi/datastall_unit.v" \
"../../../../CPU_axi/memory.v" \
"../../../../CPU_axi/axi_core.v" \
"../../../../CPU_axi/CPU_axi.gen/sources_1/bd/design_1/ip/design_1_axi_core_0_0/sim/design_1_axi_core_0_0.v" \

vcom -work axi_lite_ipif_v3_0_4 -64 -93  \
"../../../../CPU_axi/CPU_axi.gen/sources_1/bd/design_1/ipshared/66ea/hdl/axi_lite_ipif_v3_0_vh_rfs.vhd" \

vcom -work lib_pkg_v1_0_3 -64 -93  \
"../../../../CPU_axi/CPU_axi.gen/sources_1/bd/design_1/ipshared/56d9/hdl/lib_pkg_v1_0_rfs.vhd" \

vcom -work lib_srl_fifo_v1_0_3 -64 -93  \
"../../../../CPU_axi/CPU_axi.gen/sources_1/bd/design_1/ipshared/02c4/hdl/lib_srl_fifo_v1_0_rfs.vhd" \

vcom -work lib_cdc_v1_0_2 -64 -93  \
"../../../../CPU_axi/CPU_axi.gen/sources_1/bd/design_1/ipshared/ef1e/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work axi_uartlite_v2_0_33 -64 -93  \
"../../../../CPU_axi/CPU_axi.gen/sources_1/bd/design_1/ipshared/df48/hdl/axi_uartlite_v2_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -64 -93  \
"../../bd/design_1/ip/design_1_axi_uartlite_0_0/sim/design_1_axi_uartlite_0_0.vhd" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../CPU_axi" \
"../../../../CPU_axi/CPU_axi.gen/sources_1/bd/design_1/sim/design_1.v" \
"../../../../CPU_axi/CPU_axi.gen/sources_1/bd/design_1/hdl/design_1_wrapper.v" \
"../../../../CPU_axi/cpu_io_TB.v" \

vlog -work xil_defaultlib \
"glbl.v"

