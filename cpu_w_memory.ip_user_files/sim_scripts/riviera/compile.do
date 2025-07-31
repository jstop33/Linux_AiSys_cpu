transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xil_defaultlib
vlib riviera/axi_lite_ipif_v3_0_4
vlib riviera/lib_pkg_v1_0_3
vlib riviera/lib_srl_fifo_v1_0_3
vlib riviera/lib_cdc_v1_0_2
vlib riviera/axi_uartlite_v2_0_33

vmap xil_defaultlib riviera/xil_defaultlib
vmap axi_lite_ipif_v3_0_4 riviera/axi_lite_ipif_v3_0_4
vmap lib_pkg_v1_0_3 riviera/lib_pkg_v1_0_3
vmap lib_srl_fifo_v1_0_3 riviera/lib_srl_fifo_v1_0_3
vmap lib_cdc_v1_0_2 riviera/lib_cdc_v1_0_2
vmap axi_uartlite_v2_0_33 riviera/axi_uartlite_v2_0_33

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../CPU_axi" -l xil_defaultlib -l axi_lite_ipif_v3_0_4 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l lib_cdc_v1_0_2 -l axi_uartlite_v2_0_33 \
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

vcom -work axi_lite_ipif_v3_0_4 -93  -incr \
"../../../../CPU_axi/CPU_axi.gen/sources_1/bd/design_1/ipshared/66ea/hdl/axi_lite_ipif_v3_0_vh_rfs.vhd" \

vcom -work lib_pkg_v1_0_3 -93  -incr \
"../../../../CPU_axi/CPU_axi.gen/sources_1/bd/design_1/ipshared/56d9/hdl/lib_pkg_v1_0_rfs.vhd" \

vcom -work lib_srl_fifo_v1_0_3 -93  -incr \
"../../../../CPU_axi/CPU_axi.gen/sources_1/bd/design_1/ipshared/02c4/hdl/lib_srl_fifo_v1_0_rfs.vhd" \

vcom -work lib_cdc_v1_0_2 -93  -incr \
"../../../../CPU_axi/CPU_axi.gen/sources_1/bd/design_1/ipshared/ef1e/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work axi_uartlite_v2_0_33 -93  -incr \
"../../../../CPU_axi/CPU_axi.gen/sources_1/bd/design_1/ipshared/df48/hdl/axi_uartlite_v2_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../bd/design_1/ip/design_1_axi_uartlite_0_0/sim/design_1_axi_uartlite_0_0.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../CPU_axi" -l xil_defaultlib -l axi_lite_ipif_v3_0_4 -l lib_pkg_v1_0_3 -l lib_srl_fifo_v1_0_3 -l lib_cdc_v1_0_2 -l axi_uartlite_v2_0_33 \
"../../../../CPU_axi/CPU_axi.gen/sources_1/bd/design_1/sim/design_1.v" \
"../../../../CPU_axi/CPU_axi.gen/sources_1/bd/design_1/hdl/design_1_wrapper.v" \
"../../../../CPU_axi/cpu_io_TB.v" \

vlog -work xil_defaultlib \
"glbl.v"

