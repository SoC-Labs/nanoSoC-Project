#-----------------------------------------------------------------------------
# SoC Labs Environment Setup Script
# A joint work commissioned on behalf of SoC Labs, under Arm Academic Access license.
#
# Contributors
#
# David Mapstone (d.a.mapstone@soton.ac.uk)
#
# Copyright  2023-6, SoC Labs (www.soclabs.org)
#-----------------------------------------------------------------------------
# Description:
# This script sets up the environment for the SoC Labs Projects. It configures
# necessary paths, tools, and project-specific settings. The terminal echos are printed in
# different colours for visibility.
# The steps for this process are as follows:
# 1. Set the script directory as the working directory. If this is being sourced from a
#    different directory, it saves the current directory and returns to it at the end.
#    It uses the script directory as the top-level of the project.
# 2. If the unset flag (--unset) is provided as an argument, it removes configuration files
#    (.dma350_configured, autoconfig, .socinit) and exits.
# 3. Source the set_env script from soctools_flow to configure the environment.
# 4. Looks to see if the .dma350_configured file exists. If not, it copies a necessary
#    SystemVerilog file to the ARM IP library path and runs a make command to configure
#    the DMA-350 component. It then creates the .dma350_configured file to avoid
#    reconfiguring in future runs.
# 5. Sets up the system configuration by sourcing and running the autoconfig_setup.sh
#    script, which detects and configures development tools like ARM toolchains and
#    HDL simulators.
#-----------------------------------------------------------------------------
#!/bin/bash

echo -e "\033[1;32m==============================================="
echo "          SoC Labs Environment Setup"
echo -e "===============================================\033[0m"
              
# Save current directory and change to script directory
pushd . > /dev/null

# Change the colour of the terminal output for visibility
echo -e "\n\033[1;34m-----------------------------------------------"
echo "Locating set_env script directory"
echo -e "-----------------------------------------------\033[0m"

# The script directory is the top-level of the project
SCRIPT_DIR="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
cd $SCRIPT_DIR
echo "Running set_env: $SCRIPT_DIR/set_env.sh"

# Check to see if the unset flag has been provided
if [[ "$1" == "--unset" ]]; then
    # Change the terminal output colour for visibility to Red
    echo -e "\n\033[1;31m-----------------------------------------------"
    echo "Unset flag (--unset) provided. Removing environment configuration files."
    echo -e "-----------------------------------------------\033[0m"
    
    # Remove Configuration files
    rm -f .dma350_configured    
    rm -f autoconfig
    rm -f .socinit
    
    echo "Environment unset completed."
    echo "The following files have been removed if they existed:"
    echo " - .dma350_configured"
    echo " - autoconfig"
    echo " - .socinit"
    echo -e "\033[0m"
                  
    # TODO: Find the subrepository init scripts and run their unset commands too
    return
fi

# Source the project setup script
echo -e "\n\033[1;34m-----------------------------------------------"
echo "Sourcing SoC Labs Project Setup Script"
echo -e "-----------------------------------------------\033[0m"
source soctools_flow/bin/project_setup.sh $@

# Source and run autoconfig setup
echo -e "\n\033[1;34m-----------------------------------------------"
echo "Setting up System Configuration"
echo -e "-----------------------------------------------\033[0m"
source soctools_flow/bin/autoconfig_setup.sh
setup_all

# Run the init_repos script to initialize subrepositories
echo -e "\n\033[1;34m-----------------------------------------------"
echo "Initializing Subrepositories"
echo -e "-----------------------------------------------\033[0m"
source soctools_flow/bin/init_repos.sh $@
                                                             
# # Configure DMA-350 if not already configured
# # TODO: This should be moved to the nanosoc_tech repository repo_Setup script
# if [ ! -f .dma350_configured ]; then
#     echo -e "\n\033[1;34m-----------------------------------------------"
#     echo "Configuring DMA-350 within NanoSoC Technology Library"
#     echo -e "-----------------------------------------------\033[0m"
#     if [ ! -f $ARM_IP_LIBRARY_PATH/DMA-350/CG096-r0p0-00rel0/CG096-BU-50000-r0p0-00rel0/dma350/logical/models/modules/generic/address_map_m1_nanosoc.sv ]; then
#         cp nanosoc_tech/nanosoc/sldma350_tech/config/address_map_m1_nanosoc.sv $ARM_IP_LIBRARY_PATH/DMA-350/CG096-r0p0-00rel0/CG096-BU-50000-r0p0-00rel0/dma350/logical/models/modules/generic/address_map_m1_nanosoc.sv
#     fi
#     make -C nanosoc_tech/nanosoc/sldma350_tech/ config_dma_ahb
#     touch .dma350_configured
# fi

# Generate file lists for simulation
# TODO: This should be moved outside of the top-level of the project
echo -e "\n\033[1;34m-----------------------------------------------"
echo "Generating File Lists for Simulation"
echo -e "-----------------------------------------------\033[0m"
make -C nanosoc_tech flist_vfiles_nanosoc
cd ..

# Run the filelist checker to ensure all files exist
# TODO: This should be moved to the repo setup script maybe??
echo -e "\n\033[1;34m-----------------------------------------------"
echo "Check filelists to ensure all files exist"
echo -e "-----------------------------------------------\033[0m"
python $SOCLABS_SOCTOOLS_FLOW_DIR/bin/filelist_checker.py -i $SOCLABS_PROJECT_DIR/simulate/sim/hello/tbench.vc

# Return to the directory the script was sourced from
popd > /dev/null