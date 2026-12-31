//------------------------------------------------------------------------------
// File        : top.sv
// Description : Top module launching strategy_test.
//------------------------------------------------------------------------------
module top;

  import uvm_pkg::*;

  initial begin
    run_test("strategy_test");
  end

endmodule : top
