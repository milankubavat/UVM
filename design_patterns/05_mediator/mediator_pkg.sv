//------------------------------------------------------------------------------
// File        : mediator_pkg.sv
// Pattern     : Mediator (Behavioral)
//
// Why this pattern in UVM?
//   In SoC testbenches, sibling VIPs (TX agents, RX buffers, Power/Clock/Reset
//   controllers, Interrupt managers) often need to coordinate backpressure,
//   credits, and gating. Wiring peers directly to each other creates O(N^2)
//   spaghetti dependencies that prevent reusing any peer standalone.
//   A Mediator centralizes all cross-peer coordination rules so each peer
//   depends ONLY on flow_mediator_base.
//
// Architecture (Hub-and-Spoke — zero peer-to-peer handles):
//       tx_peer ──┐
//       rx_peer ──┼──► credit_flow_mediator (enforces credits + WM + power gate)
//      pwr_peer ──┘
//------------------------------------------------------------------------------
`ifndef MEDIATOR_PKG_SV
`define MEDIATOR_PKG_SV

package mediator_pkg;

  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import mediator_types_pkg::*;

  `include "flow_mediator_base.sv"
  `include "flow_peer_base.sv"
  `include "tx_peer.sv"
  `include "rx_peer.sv"
  `include "pwr_peer.sv"
  `include "credit_flow_mediator.sv"
  `include "mediator_test.sv"

endpackage : mediator_pkg

`endif // MEDIATOR_PKG_SV
