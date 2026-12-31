//------------------------------------------------------------------------------
// File        : state_pkg.sv
// Description : Package for 02_state UVM design pattern example.
//------------------------------------------------------------------------------
`ifndef STATE_PKG_SV
`define STATE_PKG_SV

package state_pkg;

  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import link_types_pkg::*;

  `include "link_state_base.sv"
  `include "link_fsm_ctx.sv"
  `include "link_recovery_state.sv"
  `include "link_active_state.sv"
  `include "link_training_state.sv"
  `include "link_idle_state.sv"
  `include "state_test.sv"

endpackage : state_pkg

`endif // STATE_PKG_SV
