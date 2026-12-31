//------------------------------------------------------------------------------
// File        : state_pkg.sv
// Pattern     : State (Behavioral — OOP Finite State Machine)
//
// Why this pattern in UVM?
//   Protocol trackers (PCIe LTSSM, Ethernet Auto-Neg/LPI, USB link states,
//   MESI cache coherency) quickly become unmaintainable as a single 1000-line
//   `case (state)` block. Encapsulating each state as its own class localizes
//   legal transitions and illegal-event checks to one small file per state.
//
// State Transition Graph:
//   IDLE --(TRAIN_REQ)--> TRAINING --(LOCK_OK)--> ACTIVE
//     ▲                                             │ ▲
//     └───────────────(RESET from any state)────────┤ │
//                                         (CRC_ERR) │ │ (RECOVER_OK)
//                                                   ▼ │
//                                                RECOVERY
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
