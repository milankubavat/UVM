//------------------------------------------------------------------------------
// File        : spec_pkg.sv
// Description : Package for 06_specification UVM design pattern example.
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
