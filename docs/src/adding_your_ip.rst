******************
Adding your IP
******************

In order to add the files for your IP there are 2 options. Either as a local version
of your project or as a remote version.
    #. Local version: you can just place your IP files into a new directory or in the system/src directory
    #. Remote version: you can fork the accelerator-project git to your own git account, this allows you to add your IP either in the system/src directory or as a git submodule.

Integrating your IP
=========================

There are 2 steps to integrating your IP in nanosoc
    #. Include your IP in the file list
    #. Instantiate your IP in the system/src/accelerator subsystem.v file

For step 1. you can add paths to your files in the flist/project/accelerator.flist file. We recommend that you use the environment variables as mentioned in section 1.4. In order for fpga and asic flows to work properly you
should split verilog and system verilog files into seperate .flist files. We suggest adding an accelerator sv.flist to the accelerator-project/flist/project directory
and adding the following to accelerator.flist

``-f $SOCLABS P ROJECT DIR/flist/project/accelerator sv.flist``

For step 2. you need to edit the accelerator subsystem.v file (found in accelerator-project/system/src/). The ports of this file are an AHB-lite port,
2x EXP DRQ (data request from accelerator to DMA), 2x EXP DLAST (last signal from DMA to accelerator), 4x EXP IRQ (Interrupts from accelerator to
CPU), and some AXI stream interfaces (these are only there if the DMA350 is configured with stream interfaces)

.. warning:: Add the option ACCELERATOR=yes to include your accelerator when you run make commands!

Configuring nanoSoC
=====================

The nanoSoC reference design allows for some configuration flexibility. Most of these configuration options are in the accelerator-project/nanosoc.config file. In
order to change this configuration, put a 'yes' next to the relevant options to include these options, otherwise leave it blank

DMA Configuration 
-------------------

The DMA options are fundamentally:

    * 1x PL230
    * 2x PL230
    * 1x DMA350

More details on these DMA IP's are available from the Arm website.

The DMA-350 also has some extra configuration options

    * DMA350 SMALL - Small configuration of DMA, 2 channels, no stream interface, no extended features
    * DMA350 DEFAULT - Default configuration of DMA, 2 channels, stream interface, extended features
    * DMA350 BIG - Big configuration of DMA, 3 channels, stream interface, extended features

If you use either the SMALL or BIG options for this, you must reconfigure the DMA-350. Follow the below steps:

    1. ``cd accelerator-project/nanosoc_tech/nanosoc/sldma350_tech``
    2. ``run make clean_ip``
    3. ``run make config_dma_ahb_small`` or ``make config_dma_ahb_big``

Mixed Signal IP
------------------

! Still under development !
You can also include mixed signal IP in this design. In order to do this you must also have the relevant IP for this


Synopsys IP
----------------

! Still under development !
If you are taping out with a TSMC 28nm node, and also have access to the Synopsys IP 