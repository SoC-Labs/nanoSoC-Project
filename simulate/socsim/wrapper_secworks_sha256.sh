#-----------------------------------------------------------------------------
# SoC Labs Simulation script for wrapper level verification testbench
# A joint work commissioned on behalf of SoC Labs, under Arm Academic Access license.
#
# Contributors
#
# David Mapstone (d.a.mapstone@soton.ac.uk)
#
# Copyright  2022, SoC Labs (www.soclabs.org)
#-----------------------------------------------------------------------------

#!/usr/bin/env bash

# Generate Stimulus from stimulus generation Script
# python3 $SECWORKS_SHA2_TECH_DIR/flow/stimgen.py
# Create Simulatiom Directory to Run in
mkdir -p $SOCLABS_PROJECT_DIR/simulate/sim/ 
mkdir -p $SOCLABS_PROJECT_DIR/simulate/sim/wrapper_secworks_sha256

cd $SOCLABS_PROJECT_DIR/simulate/sim/wrapper_secworks_sha256
# Compile Simulation
xrun \
    -64bit \
    -sv \
    -timescale 1ps/1ps \
    +access+r \
    -f $SOCLABS_PRIMITIVES_TECH_DIR/flist/primatives.flist \
    -f $SOCLABS_PROJECT_DIR/flist/wrapper_ip.flist \
    -f $SOCLABS_PROJECT_DIR/flist/ahb_ip.flist \
    -f $SOCLABS_PROJECT_DIR/flist/apb_ip.flist \
    -f $SOCLABS_PROJECT_DIR/flist/wrapper.flist \
    -f $SOCLABS_PROJECT_DIR/flist/ahb_vip.flist \
    -f $SOCLABS_PROJECT_DIR/flist/secworks_sha25_stream.flist \
    -xmlibdirname $SOCLABS_PROJECT_DIR/simulate/sim/wrapper_secworks_sha256 \
    $SOCLABS_PROJECT_DIR/wrapper/verif/tb_wrapper_secworks_sha256.sv \
    -gui \
    -top tb_wrapper_secworks_sha256