//------------------------------------------------------------------------------
// File        : top.sv
// Description : Top module launching mediator_test.
//------------------------------------------------------------------------------
module top;

  import uvm_pkg::*;

  initial begin
    run_test("mediator_test");
  end

endmodule : top
