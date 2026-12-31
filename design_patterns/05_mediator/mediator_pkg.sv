//------------------------------------------------------------------------------
// File        : mediator_pkg.sv
// Description : Package for 05_mediator UVM design pattern example.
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
