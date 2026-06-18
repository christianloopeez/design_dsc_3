#
# This file was created by Xilinx Vitis tool.
#


#
# tools
#

RM = rm -f
RMDIR = rm -rf

#
# variables
#

SDCARD_GEN = sdcard_gen
GENERATE_BIF = ::scw::generate_bif

XPFM_PATH = D:/design_dsc_3/sw/Plataforma_Zybo/export/Plataforma_Zybo/Plataforma_Zybo.xpfm
SYS_CONFIG = Plataforma_Zybo
DOMAINS = standalone_domain
BIF_PATH = D:/design_dsc_3/sw/App_Final_system/Debug/system.bif

BITSTREAM_PATH = D:/design_dsc_3/sw/App_Final/_ide/bitstream/design_1_wrapper.bit
SD_FILES = --elf D:/design_dsc_3/sw/App_Final/Debug/App_Final.elf,ps7_cortexa9_0

#
# primary build targets
#

all: sd_card

sd_card:
	-@echo Generating bif file for the system project
	generate_system_bif.bat 37454 ${XPFM_PATH} ${DOMAINS} ${BIF_PATH}
	${SDCARD_GEN} --xpfm ${XPFM_PATH} --sys_config ${SYS_CONFIG} --bif ${BIF_PATH} --bitstream ${BITSTREAM_PATH} ${SD_FILES}

clean:
	$(RMDIR) ./_sds
	${RMDIR} sd_card
	${RM} system.bif

.PHONY: all sd_card clean


