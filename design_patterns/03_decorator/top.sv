//------------------------------------------------------------------------------
// File        : top.sv
// Description : Top module launching decorator_test.
//------------------------------------------------------------------------------
module top;

  import uvm_pkg::*;

  initial begin
    run_test("decorator_test");
  end

endmodule : top
