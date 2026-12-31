//------------------------------------------------------------------------------
// File        : link_types_pkg.sv
// Pattern     : State (OOP Protocol Link FSM)
// Description : Shared link FSM event and state ID enumerations.
//------------------------------------------------------------------------------
`ifndef LINK_TYPES_PKG_SV
`define LINK_TYPES_PKG_SV

package link_types_pkg;

  typedef enum int unsigned {
    LINK_EV_RESET      = 0,
    LINK_EV_TRAIN_REQ  = 1,
    LINK_EV_LOCK_OK    = 2,
    LINK_EV_CRC_ERR    = 3,
    LINK_EV_RECOVER_OK = 4
  } link_event_e;

  typedef enum int unsigned {
    LINK_ST_IDLE     = 0,
    LINK_ST_TRAINING = 1,
    LINK_ST_ACTIVE   = 2,
    LINK_ST_RECOVERY = 3
  } link_state_id_e;

endpackage : link_types_pkg

`endif // LINK_TYPES_PKG_SV
