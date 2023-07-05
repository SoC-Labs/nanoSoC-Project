# Accelerator System Top-Level

This repo is the top-level repository which contains an example accelerator based on the secworks AES engine integrated in SoC Labs provided nanosoc chip design IP in forms of git subrepositories.

Please Fork this repository in order to build your own custom project. This can be done through the git.soton.ac.uk/soclabs/accelerator-project website and create your own custom project folder which you can then customise to suit your needs.

## Cloning this repository

This Repository contains multiple sub-repositories. In order to clone them with this repository, please use the following command:

`git clone --recurse https://git.soton.ac.uk/soclabs/accelerator-project.git`

This will clone this base repository. Change the url in the command above to clone your fork instead of the base repository.

## Setting up the Project Environment

In order to checkout all the sub-repositories in your project to their branches and set up your local environment variables, from the top-level of this project run:

`source set_env.sh`

## Adding a Custom Accelerator Repository

Custom accelerator repsitories can be added to your forked project using the following commands:

`cd $SOCLABS_PROJECT_DIR; git submodule add youracceleratorurl.git`

Once this has been done, you should see a folder at the top-level of your project containing your accelerator repository. This will be on 
## Re-creating the top-level design

Set up the environment variables and paths for this project:

`source set_env.sh` 

This sets the environment variables related to this project and creates visability to the scripts in the flow directory. 

## Running the simulation

This design instantiates a custom (AMBA-AHB) wrapper around the AES core to implement a memory-mapped 128-bit AES encrypt/decrypt accelerator that can be used as a software-driven peripheral or a semi-autonomous DMA subystem when 128-bit keys and variable length data payloads can be set up as scatter/gather descriptor chains for background processing.

To run the simulation the 'socsim' command executes the makefile in the 'nanosoc_tech' microcontroller framework. (Edit the simulator target in nanosoc_tech/nanosoc/makefile for the simulator EDA tool used). Then use the 

  `socsim system_aes128 TESTNAME=aes128_tests`

This runs the integration test program on the Arm Cortex-M0 processor using the 'system_aes128.sh' script provided in the simulate/socsim directory and the logs are produced in the simulate/sim/system_aes128/logs directory.