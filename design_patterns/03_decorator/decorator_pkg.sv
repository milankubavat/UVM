//------------------------------------------------------------------------------
// File        : decorator_pkg.sv
// Description : Package for 03_decorator UVM design pattern example.
//------------------------------------------------------------------------------
`ifndef DECORATOR_PKG_SV
`define DECORATOR_PKG_SV

package decorator_pkg;

  import uvm_pkg::*;
  `include "uvm_macros.svh"

  `include "codec_base.sv"
  `include "raw_codec.sv"
  `include "codec_decorator_base.sv"
  `include "checksum_decorator.sv"
  `include "scramble_decorator.sv"
  `include "framing_decorator.sv"
  `include "decorator_test.sv"

endpackage : decorator_pkg

`endif // DECORATOR_PKG_SV
