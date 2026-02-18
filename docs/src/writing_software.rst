*********************
Writing Software
*********************

Address Map 
=============

Summary
----------

+---------------------------+-------------------+---------------+
| Region                    | Start Address     | End Address   |
+===========================+===================+===============+
| Boot-Rom                  | 0x00000000        | 0x0FFFFFFF    |
+---------------------------+-------------------+---------------+
| Instruction Memory (SRAM) | 0x20000000        | 0x2FFFFFFF    |
+---------------------------+-------------------+---------------+
| Data Memory (SRAM)        | 0x30000000        | 0x3FFFFFFF    |
+---------------------------+-------------------+---------------+
| System IO                 | 0x40000000        | 0x5FFFFFFF    |
+---------------------------+-------------------+---------------+
| Expansion IO              | 0x60000000        | 0x7FFFFFFF    |
+---------------------------+-------------------+---------------+
| Expansion Memory Lo (SRAM)| 0x80000000        | 0x8FFFFFFF    |
+---------------------------+-------------------+---------------+
| Expansion Memory Hi (SRAM)| 0x90000000        | 0x9FFFFFFF    |
+---------------------------+-------------------+---------------+
| Expansion IO              | 0xA0000000        | 0xDFFFFFFF    |
+---------------------------+-------------------+---------------+
| System Table ROM          | 0xF0000000        | 0xF0003FFF    |
+---------------------------+-------------------+---------------+


System IO Region
---------------------
Below are the address regions for the System IO/Peripherals, detailed address
maps for each peripheral

+---------------------------+-------------------+---------------+
| Region                    | Start Address     | End Address   |
+===========================+===================+===============+
| Timer 0                   | 0x40000000        | 0x40000FFF    |
+---------------------------+-------------------+---------------+
| Timer 1                   | 0x40001000        | 0x40001FFF    |
+---------------------------+-------------------+---------------+
| Dual Timer                | 0x40002000        | 0x40003FFF    |
+---------------------------+-------------------+---------------+
| UART 0                    | 0x40004000        | 0x40004FFF    |
+---------------------------+-------------------+---------------+
| UART 1                    | 0x40005000        | 0x40005FFF    |
+---------------------------+-------------------+---------------+
| UART 2                    | 0x40006000        | 0x40007FFF    |
+---------------------------+-------------------+---------------+
| Watchdog Timer            | 0x40008000        | 0x40008FFF    |
+---------------------------+-------------------+---------------+
| USRT 2                    | 0x4000E000        | 0x4000EFFF    |
+---------------------------+-------------------+---------------+
| DMA 0 Base                | 0x4000F000        | 0x4000EFFF    |
+---------------------------+-------------------+---------------+
| GPIO 0                    | 0x40010000        | 0x40010FFF    |
+---------------------------+-------------------+---------------+
| GPIO 1                    | 0x40011000        | 0x40011FFF    |
+---------------------------+-------------------+---------------+
| System Control            | 0x4001F000        | 0x4001FFFF    |
+---------------------------+-------------------+---------------+
| Synopsys PVT (if used)    | 0x40021000        | 0x40021FFF    |
+---------------------------+-------------------+---------------+

Adding Tests
================
To add your own testcodes to run on nanosoc in the simulation environment,
you can add these to the accelerator-project/system/testcodes directory.

    1. Create a new directory for your testcode
    2. Create a .c source file with the same name as the directory
    3. Copy the makefile from one of the example testcodes to your test code directory
    4. Edit the TESTNAME variable in the new makefile to the name of your test
    5. If you want to run any ADP code before your test, add an adp.cmp file (example in the adp v4 cmd tests)
    6. If you want to preload expansion memories, add an expram l.hex and/or expram h.hex
    7. Add the name of your test to the accelerator-project/system/software list.txt file

Preloading expansion memories
==================================

You may want to load test vectors directly into the expansion memories to run your tests. Doing this can save space in the instruction memory space as you
then don't have to load data in as arrays or vectors in your testcode. Instead you can use the simulator to automatically load these memories at the start of
simulation.

To do this, simply add an ”expram l.hex” file and/or ”expram h.hex” file to
your testcode directory. These files will then be loaded to the EXPRAM L or
EXPRAM H region repectively. These can then be addressed in your testcode
from 0x80000000 for EXPRAM L and 0x90000000 for EXPRAM H.
The expram l.hex files must be ASCII text files with a single byte per line.
They will look very similar to the .hex files that are used to preload the instruction memory.
