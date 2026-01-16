#-----------------------------------------------------------------------------
# SoCLabs Top-Level Makefile 
# - Includes other Makefiles in flow directory
# A joint work commissioned on behalf of SoC Labs, under Arm Academic Access license.
#
# Contributors
#
# David Mapstone (d.a.mapstone@soton.ac.uk)
#
# Copyright (C) 2026, SoC Labs (www.soclabs.org)
#-----------------------------------------------------------------------------
# Description:
# This is the top-level Makefile for SoC Labs projects. This will contain targets
# for running simulations and things that were historically done through socsim. 
#-----------------------------------------------------------------------------

# Default Variable Values
#------------------------------------------------
# Variables for controlling simulation
TESTNAME ?= hello

# Select which simulator to use (mti/vcs/xm/iverilog)
SIMULATOR ?= mti

# QuickStart IP - use the quickstart IP instead of AAA
# (yes/no)
QUICKSTART ?= no

# Instantiate an Accelerator
#(yes/no)
ACCELERATOR ?= no

# Location where simulation files will be ran
TOP_LEVEL_SIM_DIR ?= $(SOCLABS_PROJECT_DIR)/simulate/sim
BUILD_DIR         ?= $(SOCLABS_PROJECT_DIR)/build

# Allow simulations to be ran with or without accelerators
ifeq ($(ACCELERATOR),yes)
    ACCELERATOR_SUFFIX = accel
else
    ACCELERATOR_SUFFIX = no_accel
endif

# Allow simulatiosn to be ran as quickstart or unobfriscated IP
ifeq ($(QUICKSTART),yes)
    QS_SUFFIX = qs
else
    QS_SUFFIX = no_qs
endif

# Combined path with different 
SIMULATION_DIR    := $(TOP_LEVEL_SIM_DIR)/$(QS_SUFFIX)/$(ACCELERATOR_SUFFIX)/$(TESTNAME)

#------------------------------------------------
#------------------------------------------------
# Supporting Targets
#------------------------------------------------
$(SIMULATION_DIR):
	@mkdir -p $@
	
#------------------------------------------------
# Targets for running simulations
#------------------------------------------------
.PHONY: test_nanosoc regression_nanosoc sim_clean

test:
	echo $(SOCLABS_PROJECT_DIR)

# Run a NanoSoC Simulation
test_nanosoc: $(SIMULATION_DIR)
	@echo "NanoSoC Test Target Reached"
	$(MAKE) -C $(SOCLABS_NANOSOC_TECH_DIR) run_$(SIMULATOR) \
		SIM_DIR=$(SIMULATION_DIR) \
		TESTNAME=$(TESTNAME) \
		QUICKSTART=$(QUICKSTART)

#socsim regression_nanosoc QUICKSTART=yes
regression_nanosoc:
	@echo "NanoSoC Regression Target Reached"
	$(MAKE) -C $(SOCLABS_NANOSOC_TECH_DIR) regression \
		SIMULATOR=$(SIMULATOR) \
		SIM_DIR=$(SIMULATION_DIR) \
		ACCELERATOR=$(ACCELERATOR) \
		FAST_SIM=no

sim_clean:
	@echo "NanoSoC Simulation Clean Target Reached"
	rm -rf $(SIMULATION_DIR)
	rm -rf $(BUILD_DIR)