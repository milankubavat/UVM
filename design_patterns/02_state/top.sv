//------------------------------------------------------------------------------
// File        : top.sv
// Description : Top module launching state_test.
//------------------------------------------------------------------------------
module top;

  import uvm_pkg::*;

  initial begin
    run_test("state_test");
  end

endmodule : top
