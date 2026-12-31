//------------------------------------------------------------------------------
// File        : link_recovery_state.sv
// Pattern     : State (OOP Protocol Link FSM)
// Description : RECOVERY state handling RECOVER_OK -> ACTIVE and RESET -> IDLE.
//------------------------------------------------------------------------------
`ifndef LINK_RECOVERY_STATE_SV
`define LINK_RECOVERY_STATE_SV

typedef class link_idle_state;
typedef class link_active_state;

class link_recovery_state extends link_state_base;

  `uvm_object_utils(link_recovery_state)

  function new(string name = "link_recovery_state");
    super.new(name);
  endfunction

  virtual function link_state_id_e get_id();
    return LINK_ST_RECOVERY;
  endfunction

  virtual function bit handle_event(link_fsm_ctx ctx, link_event_e ev);
    case (ev)
      LINK_EV_RECOVER_OK: begin
        link_active_state next_st = link_active_state::type_id::create("active_st");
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

endclass : link_recovery_state

`endif // LINK_RECOVERY_STATE_SV
