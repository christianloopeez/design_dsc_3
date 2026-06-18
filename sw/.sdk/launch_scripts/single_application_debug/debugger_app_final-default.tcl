connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Digilent Zybo Z7 210351B3E430A" && level==0} -index 1
fpga -file D:/design_dsc_3/sw/App_Final/_ide/bitstream/design_1_wrapper.bit
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw D:/design_dsc_3/sw/Plataforma_Zybo/export/Plataforma_Zybo/hw/design_1_wrapper.xsa -mem-ranges [list {0x40000000 0xbfffffff}]
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source D:/design_dsc_3/sw/App_Final/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow D:/design_dsc_3/sw/App_Final/Debug/App_Final.elf
configparams force-mem-access 0
targets -set -nocase -filter {name =~ "*A9*#0"}
con
