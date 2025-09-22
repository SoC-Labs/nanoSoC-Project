#-----------------------------------------------------------------------------
# SoC Labs Environment Setup Script
# A joint work commissioned on behalf of SoC Labs, under Arm Academic Access license.
#
# Contributors
#
# David Mapstone (d.a.mapstone@soton.ac.uk)
#
# Copyright  2023-5, SoC Labs (www.soclabs.org)
#-----------------------------------------------------------------------------
#!/bin/bash

# Save current directory and change to script directory
pushd .

# The script directory is the top-level of the prohject
SCRIPT_DIR="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
cd $SCRIPT_DIR

# Source set_env script from soctools_flow
source soctools_flow/bin/project_setup.sh $@
if [ ! -f .dma350_configured ]; then
    if [ ! -f $ARM_IP_LIBRARY_PATH/DMA-350/CG096-r0p0-00rel0/CG096-BU-50000-r0p0-00rel0/dma350/logical/models/modules/generic/address_map_m1_nanosoc.sv ]; then
        cp nanosoc_tech/nanosoc/sldma350_tech/config/address_map_m1_nanosoc.sv $ARM_IP_LIBRARY_PATH/DMA-350/CG096-r0p0-00rel0/CG096-BU-50000-r0p0-00rel0/dma350/logical/models/modules/generic/address_map_m1_nanosoc.sv
    fi
    make -C nanosoc_tech/nanosoc/sldma350_tech/ config_dma_ahb
    touch .dma350_configured
fi

echo Checking system configuration

if [ $(type -P armasm) ]; then
    echo TOOL_CHAIN = ds5 > autoconfig
elif [ $(type -P armclang) ]; then
    echo TOOL_CHAIN = ds6 > autoconfig
elif [ $(type -P arm-none-eabi-gcc) ]; then
    echo TOOL_CHAIN = gcc > autoconfig
else
    echo ERROR NO SOFTWARE COMPILER
fi

if [ $(type -P vsim) ]; then
    echo SIMULATOR = mti >> autoconfig
elif [ $(type -P vcs) ]; then
    echo SIMULATOR = vcs >> autoconfig
elif [ $(type -P xm) ]; then
    echo SIMULATOR = gcc >> autoconfig
elif [ $(type -P iverilog) ]; then
    echo SIMULATOR = iverilog >> autoconfig
else
    echo ERROR NO SIMULATOR
fi


cd ./nanosoc_tech; make flist_vfiles_nanosoc
cd ..

python $SOCLABS_SOCTOOLS_FLOW_DIR/bin/filelist_checker.py -i ./simulate/sim/hello/tbench.vc

# Return to the directory the script was sourced from
popd