//----------------------------------------------------------
// Start Date: 8 Apr 2020
// Last Modified:
// Author: Milan Kubavat
//
// Description: top module
//----------------------------------------------------------

`timescale 1ns/1ps

module top();

  `include "uvm_macros.svh"
  import uvm_pkg::*;
  import spi_common_pkg::*;

  logic clock;

  // replace with clock generator
  initial begin
    clock = 1'b0;
    forever #10ns clock = !clock;
  end

  // instantiating interface and providing reference clock
  // to generate serial clock
  spi_interface spi_intf(clock);

  initial begin
    $dumpvars();
`ifdef QUESTA
    $wlfdumpvars(4, top);
`endif
    // setting spi_intf in config db
    uvm_config_db#(virtual spi_interface)::set(null, "uvm_test_top*", SPI_VIF_KEY, spi_intf);
    run_test();
  end

endmodule : top
