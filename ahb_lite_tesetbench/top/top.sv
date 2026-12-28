//----------------------------------------------------------
// Start Date: 10 Apr 2020
// Last Modified:
// Author: Milan Kubavat
//
// Description: top module
//----------------------------------------------------------

`timescale 1ns/1ps

module top();

  `include "uvm_macros.svh"
  import uvm_pkg::*;
  import ahb_common_pkg::*;

  logic clock;

  // replace with clock generator
  initial begin
    clock = 1'b0;
    forever #10ns clock = !clock;
  end

  // instantiating interface and providing reference clock
  // to generate serial clock
  ahb_interface ahb_intf(clock);

  initial begin
    // setting ahb_interface in config db
    uvm_config_db#(virtual ahb_interface)::set(null, "uvm_test_top*", AHB_VIF_KEY, ahb_intf);
    run_test();
  end

endmodule : top
