//------------------------------------------------------------------------------
// File        : link_idle_state.sv
// Pattern     : State (OOP Protocol Link FSM)
// Description : IDLE state handling TRAIN_REQ -> TRAINING and RESET -> IDLE.
//------------------------------------------------------------------------------
`ifndef LINK_IDLE_STATE_SV
`define LINK_IDLE_STATE_SV

class link_idle_state extends link_state_base;

  `uvm_object_utils(link_idle_state)

  function new(string name = "link_idle_state");
    super.new(name);
  endfunction

  virtual function link_state_id_e get_id();
    return LINK_ST_IDLE;
  endfunction

  virtual function bit handle_event(link_fsm_ctx ctx, link_event_e ev);
    case (ev)
      LINK_EV_TRAIN_REQ: begin
        link_training_state next_st = link_training_state::type_id::create("training_st");
        ctx.transition_to(next_st);
        return 1'b1;
      end
      LINK_EV_RESET: return 1'b1;
      default:       return 1'b0;
    endcase
  endfunction

endclass : link_idle_state

`endif // LINK_IDLE_STATE_SV
