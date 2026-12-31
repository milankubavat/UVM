//------------------------------------------------------------------------------
// File        : mediator_types_pkg.sv
// Pattern     : Mediator (Decoupled Multi-Agent Flow & Power Coordinator)
// Description : Shared peer event enum for mediator communication.
//------------------------------------------------------------------------------
`ifndef MEDIATOR_TYPES_PKG_SV
`define MEDIATOR_TYPES_PKG_SV

package mediator_types_pkg;

  typedef enum int unsigned {
    PEER_EV_TX_REQ        = 0,
    PEER_EV_RX_HIGH_WM    = 1,
    PEER_EV_RX_DRAINED    = 2,
    PEER_EV_PWR_GATE_ON   = 3,
    PEER_EV_PWR_GATE_OFF  = 4
  } peer_event_e;

endpackage : mediator_types_pkg

`endif // MEDIATOR_TYPES_PKG_SV
