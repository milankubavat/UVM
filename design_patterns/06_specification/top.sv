//------------------------------------------------------------------------------
// File        : top.sv
// Description : Top module launching spec_test.
//------------------------------------------------------------------------------
module top;

  import uvm_pkg::*;

  initial begin
    run_test("spec_test");
  end

endmodule : top
