//------------------------------------------------------------------------------
// File        : decorator_pkg.sv
// Pattern     : Decorator (Structural)
//
// Why this pattern in UVM?
//   Communication protocols layer optional byte transforms (CRC/FEC,
//   scrambling, MACsec encryption, SOF/EOF framing, fault injection). Using
//   inheritance creates a 2^N subclass explosion (e.g., ScrambledCrcFramedCodec).
//   Decorators share the exact same codec_base interface and wrap each other
//   dynamically at runtime in any order.
//
// Runtime Wrapping Stack (encode goes inner->outer; decode unwinds outer->inner):
//   framing_decorator
//     └─► scramble_decorator
//           └─► checksum_decorator
//                 └─► raw_codec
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
