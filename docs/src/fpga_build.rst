*********************
FPGA Flow
*********************

Building the FPGA image
==============================

To build the FPGA image, run the below command from the nanosoc tech directory:
``make build_fpga ACCELERATOR=yes FPGA=x``

Where x is either zcu104, mps3, kr260, kv260, z2. If you would like another FPGA target to be included please contact the soclabs team or raise an issue
on the accelerator-project git