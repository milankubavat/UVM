//------------------------------------------------------------------------------
// File        : top.sv
// Description : Top module launching cor_test.
//------------------------------------------------------------------------------
module top;

  import uvm_pkg::*;

  initial begin
    run_test("cor_test");
  end

endmodule : top
