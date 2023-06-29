//-----------------------------------------------------------------------------
// SoC Labs Basic Example Accelerator Wrapper
// A joint work commissioned on behalf of SoC Labs; under Arm Academic Access license.
//
// Contributors
//
// David Mapstone (d.a.mapstone@soton.ac.uk)
// David Flynn    (d.w.flynn@soton.ac.uk)
//
// Copyright (C) 2023; SoC Labs (www.soclabs.org)
//-----------------------------------------------------------------------------

module accelerator_subsystem #(
  parameter SYS_ADDR_W=32,
  parameter SYS_DATA_W=32,
  parameter AHBADDRWIDTH=16,
  parameter INPACKETWIDTH=128,
  parameter CFGSIZEWIDTH=64,
  parameter CFGSCHEMEWIDTH=2,
  parameter OUTPACKETWIDTH=128,
  parameter CFGNUMIRQ=4
  ) (
    input  wire                      HCLK,       // Clock
    input  wire                      HRESETn,    // Reset

    // AHB connection to Initiator
    input  wire                      HSEL,
    input  wire   [SYS_ADDR_W-1:0]   HADDR,
    input  wire   [1:0]              HTRANS,
    input  wire   [2:0]              HSIZE,
    input  wire   [3:0]              HPROT,
    input  wire                      HWRITE,
    input  wire                      HREADY,
    input  wire   [SYS_DATA_W-1:0]   HWDATA,

    output wire                      HREADYOUT,
    output wire                      HRESP,
    output wire   [SYS_DATA_W-1:0]   HRDATA,

    // Data Request Signal to DMAC
    output wire   [1:0]              EXP_DRQ,
    input  wire   [1:0]              EXP_DLAST,
    
    // Interrupts
    output wire   [CFGNUMIRQ-1:0]    EXP_IRQ

  );
  
  soclabs_ahb_aes128_ctrl u_exp_aes128 (
    .ahb_hclk        (HCLK),
    .ahb_hresetn     (HRESETn),
    .ahb_hsel        (HSEL),
    .ahb_haddr16     (HADDR[AHBADDRWIDTH-1:0]),
    .ahb_htrans      (HTRANS),
    .ahb_hwrite      (HWRITE),
    .ahb_hsize       (HSIZE),
    .ahb_hprot       (HPROT),
    .ahb_hwdata      (HWDATA),
    .ahb_hready      (HREADY),
    .ahb_hrdata      (HRDATA),
    .ahb_hreadyout   (HREADYOUT),
    .ahb_hresp       (HRESP),
    .drq_ipdma128    (EXP_DRQ[0]),
    .dlast_ipdma128  (1'b0),
    .drq_opdma128    (EXP_DRQ[1]),
    .dlast_opdma128  (1'b0),
    .irq_key128      (EXP_IRQ[0]),
    .irq_ip128       (EXP_IRQ[1]),
    .irq_op128       (EXP_IRQ[2]),
    .irq_error       (EXP_IRQ[3]),
    .irq_merged      ( )
  );

endmodule
