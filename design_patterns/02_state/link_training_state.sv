//------------------------------------------------------------------------------
// File        : link_training_state.sv
// Pattern     : State (OOP Protocol Link FSM)
// Description : TRAINING state handling LOCK_OK -> ACTIVE and RESET -> IDLE.
//------------------------------------------------------------------------------
`ifndef LINK_TRAINING_STATE_SV
`define LINK_TRAINING_STATE_SV

class link_training_state extends link_state_base;

  `uvm_object_utils(link_training_state)

  function new(string name = "link_training_state");
    super.new(name);
  endfunction

  virtual function link_state_id_e get_id();
    return LINK_ST_TRAINING;
  endfunction

  virtual function bit handle_event(link_fsm_ctx ctx, link_event_e ev);
    case (ev)
      LINK_EV_LOCK_OK: begin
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

endclass : link_training_state

`endif // LINK_TRAINING_STATE_SV
