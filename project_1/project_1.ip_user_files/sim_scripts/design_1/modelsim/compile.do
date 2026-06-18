vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xilinx_vip
vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/lib_cdc_v1_0_2
vlib modelsim_lib/msim/proc_sys_reset_v5_0_13

vmap xilinx_vip modelsim_lib/msim/xilinx_vip
vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap lib_cdc_v1_0_2 modelsim_lib/msim/lib_cdc_v1_0_2
vmap proc_sys_reset_v5_0_13 modelsim_lib/msim/proc_sys_reset_v5_0_13

vlog -work xilinx_vip -64 -incr -sv -L axi_vip_v1_1_6 -L processing_system7_vip_v1_0_8 -L xilinx_vip "+incdir+D:/Vivado/2019.2/data/xilinx_vip/include" \
"D:/Vivado/2019.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"D:/Vivado/2019.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"D:/Vivado/2019.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"D:/Vivado/2019.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"D:/Vivado/2019.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"D:/Vivado/2019.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"D:/Vivado/2019.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"D:/Vivado/2019.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"D:/Vivado/2019.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm -64 -incr -sv -L axi_vip_v1_1_6 -L processing_system7_vip_v1_0_8 -L xilinx_vip "+incdir+../../../../project_1.srcs/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../project_1.srcs/sources_1/bd/design_1/ipshared/2d50/hdl" "+incdir+../../../../project_1.srcs/sources_1/bd/design_1/ip/design_1_processing_system7_0_0" "+incdir+D:/Vivado/2019.2/data/xilinx_vip/include" \
"D:/Vivado/2019.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/Vivado/2019.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -64 -93 \
"D:/Vivado/2019.2/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xil_defaultlib -64 -93 \
"../../../bd/design_1/ipshared/1a6f/hdl/AXI_DAC_Controller_v1_0_S00_AXI.vhd" \
"../../../bd/design_1/ipshared/1a6f/src/AddrCtrl.vhd" \
"../../../bd/design_1/ipshared/1a6f/src/DAC_FSM.vhd" \
"../../../bd/design_1/ipshared/1a6f/src/DAC_ShiftRegister.vhd" \
"../../../bd/design_1/ipshared/1a6f/src/DAC_Controller.vhd" \
"../../../bd/design_1/ipshared/1a6f/src/RAM_DualPort.vhd" \
"../../../bd/design_1/ipshared/1a6f/src/TOP_DAC_System.vhd" \
"../../../bd/design_1/ipshared/1a6f/hdl/AXI_DAC_Controller_v1_0.vhd" \
"../../../bd/design_1/ip/design_1_AXI_DAC_Controller_0_0/sim/design_1_AXI_DAC_Controller_0_0.vhd" \

vcom -work lib_cdc_v1_0_2 -64 -93 \
"../../../../project_1.srcs/sources_1/bd/design_1/ipshared/ef1e/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work proc_sys_reset_v5_0_13 -64 -93 \
"../../../../project_1.srcs/sources_1/bd/design_1/ipshared/8842/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -64 -93 \
"../../../bd/design_1/ip/design_1_proc_sys_reset_0_0/sim/design_1_proc_sys_reset_0_0.vhd" \
"../../../bd/design_1/ip/design_1_processing_system7_0_0/design_1_processing_system7_0_0_sim_netlist.vhdl" \
"../../../bd/design_1/ip/design_1_xbar_0/design_1_xbar_0_sim_netlist.vhdl" \
"../../../bd/design_1/ipshared/fd83/src/ADC_Controller.vhd" \
"../../../bd/design_1/ipshared/fd83/hdl/AXI_ADC_Controller_v1_0_S00_AXI.vhd" \
"../../../bd/design_1/ipshared/fd83/src/FSM.vhd" \
"../../../bd/design_1/ipshared/fd83/src/Prescaler.vhd" \
"../../../bd/design_1/ipshared/fd83/src/ShiftRegister.vhd" \
"../../../bd/design_1/ipshared/fd83/src/contador.vhd" \
"../../../bd/design_1/ipshared/fd83/hdl/AXI_ADC_Controller_v1_0.vhd" \
"../../../bd/design_1/ip/design_1_AXI_ADC_Controller_0_2/sim/design_1_AXI_ADC_Controller_0_2.vhd" \
"../../../bd/design_1/ipshared/9e9e/hdl/AXI_DSP_Filters_v1_0_S00_AXI.vhd" \
"../../../bd/design_1/ipshared/9e9e/src/FIR_Filter.vhd" \
"../../../bd/design_1/ipshared/9e9e/src/Freq_measurer.vhd" \
"../../../bd/design_1/ipshared/9e9e/src/MAV.vhd" \
"../../../bd/design_1/ipshared/9e9e/src/MAV_Calc.vhd" \
"../../../bd/design_1/ipshared/9e9e/src/RAM_Block.vhd" \
"../../../bd/design_1/ipshared/9e9e/hdl/AXI_DSP_Filters_v1_0.vhd" \
"../../../bd/design_1/ip/design_1_AXI_DSP_Filters_0_0/sim/design_1_AXI_DSP_Filters_0_0.vhd" \
"../../../bd/design_1/ip/design_1_auto_pc_0/design_1_auto_pc_0_sim_netlist.vhdl" \
"../../../bd/design_1/sim/design_1.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

