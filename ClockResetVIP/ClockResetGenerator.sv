`timescale 1ns/1ps

module ClockResetGenerator(output clock, reset);

  `include "uvm_macros.svh"

  import uvm_pkg::*;
  import ClockResetPkg::*;

  ClockResetIf ClockResetInterface();

  assign clock = ClockResetInterface.clock;
  assign reset = ClockResetInterface.reset;

  initial begin
    uvm_config_db#(virtual ClockResetIf)::set(null, "uvm_test_top*", CR_VIF_KEY, ClockResetInterface);
    run_test();
  end

endmodule : ClockResetGenerator


