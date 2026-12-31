//------------------------------------------------------------------------------
// File        : link_active_state.sv
// Pattern     : State (OOP Protocol Link FSM)
// Description : ACTIVE state handling CRC_ERR -> RECOVERY and RESET -> IDLE.
//------------------------------------------------------------------------------
`ifndef LINK_ACTIVE_STATE_SV
`define LINK_ACTIVE_STATE_SV

class link_active_state extends link_state_base;

  `uvm_object_utils(link_active_state)

  function new(string name = "link_active_state");
    super.new(name);
  endfunction

  virtual function link_state_id_e get_id();
    return LINK_ST_ACTIVE;
  endfunction

  virtual function bit handle_event(link_fsm_ctx ctx, link_event_e ev);
    case (ev)
      LINK_EV_CRC_ERR: begin
        link_recovery_state next_st = link_recovery_state::type_id::create("recovery_st");
        ctx.transition_to(next_st);
        return 1'b1;
      end
      LINK_EV_RESET: begin
        link_idle_state next_st = link_idle_state::type_id::create("idle_st");
        ctx.transition_to(next_st);
        return 1'b1;
      end
      default: return 1'b0;
    endcase
  endfunction

endclass : link_active_state

`endif // LINK_ACTIVE_STATE_SV
