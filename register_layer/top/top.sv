`timescale 1ns/1ps

module top;

  `include "uvm_macros.svh"
  import uvm_pkg::*;
  import tb_pkg::*;

  bit clock;
  bit reset_b;

  initial forever #10ns clock = !clock;

  initial begin
    reset_b = 1'b0;
    #25ns reset_b = 1'b1;
  end

  intf intf(.clock(clock), .reset_b(reset_b));

  dut dut(
    .clock   (intf.clock),
    .reset_b (intf.reset_b),
    .rw      (intf.rw),
    .addr    (intf.addr),
    .wdata   (intf.wdata),
    .rdata   (intf.rdata)
  );

  initial begin
    uvm_config_db#(virtual intf)::set(null, "uvm_test_top.env*", REG_VIF_KEY, intf);
    run_test();
  end

endmodule : top
