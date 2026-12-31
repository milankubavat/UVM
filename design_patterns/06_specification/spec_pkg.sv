//------------------------------------------------------------------------------
// File        : spec_pkg.sv
// Pattern     : Specification (Behavioral)
//
// Why this pattern in UVM?
//   Scoreboards, protocol checkers, and coverage collectors constantly filter
//   transactions using compound boolean rules (e.g., "VLAN-tagged AND Jumbo
//   AND valid CRC", or "bad CRC OR oversize -> expect DUT drop"). Duplicating
//   ad-hoc `if (a && !b || c)` expressions across components drifts over time.
//   Specification turns each atomic rule into a reusable object with fluent
//   AND / OR / NOT combinators.
//
// Expression Tree Example:
//           and_spec
//          /        \
//      and_spec    is_valid_crc_spec
//      /      \
// is_vlan   is_jumbo
//------------------------------------------------------------------------------
`ifndef SPEC_PKG_SV
`define SPEC_PKG_SV

package spec_pkg;

  import uvm_pkg::*;
  `include "uvm_macros.svh"

  `include "spec_frame.sv"
  `include "frame_spec_base.sv"
  `include "and_spec.sv"
  `include "or_spec.sv"
  `include "not_spec.sv"
  `include "is_vlan_spec.sv"
  `include "is_jumbo_spec.sv"
  `include "is_valid_crc_spec.sv"
  `include "spec_test.sv"

endpackage : spec_pkg

`endif // SPEC_PKG_SV
