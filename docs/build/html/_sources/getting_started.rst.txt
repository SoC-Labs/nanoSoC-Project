******************
Getting Started 
******************

nanoSoC is the entry level reference design within SoC Labs. It is ideal for small academic projects that can be undertaken by PhD 
or other students to evaluate research hardware such as a custom accelerators or signal processing subsystems with a low cost of 
fabrication and evaluation. nanoSoC is silicon proven using the TSMC 65nm process.

This document is designed as a guide on how to use nanoSoC, if you would like more information on the SoC itself, please see https://soclabs.org/reference-design/nanosoc
Or you can view other reference designs at https://soclabs.org


Pre-requisites
===================

The nanoSoC repository contains all the wrappers and system integrations of the Arm IP's. The IP's themselves are not included in the repository
as these are licensed by Arm.

In order to gain access to the Arm IP. If you are part of an academic insitution, you can sign up to `Arm's Academic Access program (AAA) <https://www.arm.com/resources/research/enablement/academic-access-inquiry>`__
This program is an agreement between your institution and Arm, so you must be an academic or educator within the institution to make this agreement.
Your institution may already be signed up, in which case you can contact your internal user manager to gain access to the IP download site.

IP
-----

Once you have access to the Arm IP library, you will need to download and set up your environment with the IP. Soclabs provide a script for 
unpacking and setting up the IP in a way that can be used with our reference SoC's (`SoCLabs Arm IP Environment <https://git.soton.ac.uk/soclabs/soclabs-arm-ip-environment>`__)

The IP that you need from arm is:

    * Cortex-M0
    * Corstone-101
    * (Optional) PL230
    * (Optional) DMA-350

Once you have downloaded and unpacked the IP, you will need to set an environment variable in your system to point to this location, you can do this by
adding ``export ARM_IP_LIBRARY_PATH=/path/to/this`` to your .bashrc file.


Software
----------

Simulator
^^^^^^^^^^
You will need a simulator in order to develop with nanoSoC. We have developed flows for:

    * Synopsys VCS
    * Siemens QuestaSim
    * Cadence Xcelium
    * Icarus Verilog

Firmware Compiler
^^^^^^^^^^^^^^^^^^
We recommend using the Arm DS-5 compiler as we have found this gives the best results in terms
of code size (and memory is very limited in nanoSoC to keep area and cost minimized)

You can download the Arm DS-5 compiler as part of the Hardware Success Kit (available from the Arm IP download site)

FPGA Build
^^^^^^^^^^^^^^
FPGA targets are available mostly for xilinx Pynq platforms (Z2, ZCU104, Kria KV/KR260). We recommend using
xilinx Vivado (v2025)

ASIC
^^^^^^^^^
nanoSoC has been taped out using a Cadence Genus/Innovus flow. Flows are also available for Synopsys Fusion Compiler.


Repository Structure
-----------------------

Below is the repository structure showing all the dependancies from the top level nanoSoC project.

    * accelerator-wrapper-tech - includes some wrappers/IPs that may be useful for your accelerator
    * asic_flow - includes generic flows for ASIC implementation
    * asic-lib-tech - includes wrappers for ASIC implementation for memories etc. 
    * docs - documentation for the use of nanoSoC (i.e. what you're reading now)
    * env - scripts for setup of environment variables used by nanoSoC
    * flist - file lists used by the tools
    * fpga-lib-tech - includes wrappers for FPGA specific implementation
    * generic-lib-tech - includes wrappers for behavioural implementation
    * nanosoc-tech - the core nanoSoC technology
        * sl-ams-tech - analog/mixed-signal behavioural models 
        * slcorem0-tech - Cortex M0 wrappers and supporting files
        * sldma230-tech - PL230 DMA wrappers and supporting files
        * sldm350-tech - DMA350 wrappers and supporting files
        * socdebug-tech - Ascii debug controller and other debug IP
        * synopsys-28nm-slm-integration - Wrappers for Synopsys' TSMC 28nm SLM IP
    * rtl-primitives-tech - IPs such as FIFO
    * soctools-flow - supporting scripts for flows

Cloning the Repository
--------------------------
This Repository contains multiple sub-repositories. In order to clone them with this repository, please use the following command:

``git clone --recurse https://git.soton.ac.uk/soclabs/accelerator-project.git``

At this stage you can also add your submodule with:

``git submodule add``

After doing this you should update the projbranch file to include your repository name (as it appears in .gitmodules) and the branch. This will allow the set_env.sh script to pull in your repository when updates are made
At this point you may also like to edit the /env/dependency_env.sh to include your accelerator directory for example:
export ACCELERATOR_DIR="$SOCLABS_PROJECT_DIR/accelerator"

Setting up the Project Environment
--------------------------------------
Every time you wish to run commands in this project, you will need to make sure the set environment script has been run for your current terminal session. This is done by moving to the top-level of the project and running:

``source set_env.sh``

This sets the environment variables related to this project and creates visability to the scripts in the flow directory.

Updating Subrepositories
---------------------------

Once you have run a source set_env.sh in your current terminal, you are then able to update all your repositories to their latest version by running:

``socpull``

This runs a git pull on all repositories in your project.

First-time simulation
-------------------------

Before adding your IP to nanoSoC, we recommend that you run a "hello world" simulation to make sure that your environment is setup correctly.
You can do this by running:

``source set_env.sh``

``cd nanosoc_tech``

``make run``

This will run through the compilation and simulation of nanoSoC. In the following steps:

    #. Compilation the bootrom Software
    #. Compilation of the testcode (hello in this case)
    #. Compilation of the HDL with the simulator
    #. Running the simulation

The final output from this should be:

| ]<#> 0x50c1ab04
|
| #
| SoCLabs NanoSoC'25 ARM-CM0+ADP+EXTIO-DMA 20250412
| REMAP->IMEM0
| Hello world
| ** TEST PASSED **
| Test Ended
