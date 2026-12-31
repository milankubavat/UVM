//------------------------------------------------------------------------------
// File        : link_fsm_ctx.sv
// Pattern     : State (OOP Protocol Link FSM)
// Description : Context component delegating protocol events to its active
//               state object instead of a monolithic case(state) block.
//------------------------------------------------------------------------------
`ifndef LINK_FSM_CTX_SV
`define LINK_FSM_CTX_SV

class link_fsm_ctx extends uvm_component;

  `uvm_component_utils(link_fsm_ctx)

  protected link_state_base current_state    = null;
  int unsigned              transition_cnt   = 0;
  int unsigned              illegal_ev_cnt   = 0;

  function new(string name = "link_fsm_ctx", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void set_initial_state(link_state_base init_st);
    current_state = init_st;
  endfunction

  function void transition_to(link_state_base next_st);
    link_state_id_e prev_id = (current_state != null) ? current_state.get_id() : LINK_ST_IDLE;
    current_state = next_st;
    transition_cnt++;
    `uvm_info("LINK_FSM",
              $sformatf("Transition %0d: %s -> %s",
                        transition_cnt, prev_id.name(), current_state.get_id().name()),
              UVM_MEDIUM)
  endfunction

  function link_state_id_e get_state_id();
    return (current_state != null) ? current_state.get_id() : LINK_ST_IDLE;
  endfunction

  function bit dispatch_event(link_event_e ev);
    if (current_state == null) begin
      `uvm_fatal("LINK_FSM", "Current state is null in link_fsm_ctx")
    end
    if (!current_state.handle_event(this, ev)) begin
      illegal_ev_cnt++;
      return 1'b0;
    end
    return 1'b1;
  endfunction

endclass : link_fsm_ctx

`endif // LINK_FSM_CTX_SV
