//------------------------------------------------------------------------------
// File        : link_state_base.sv
// Pattern     : State — Abstract State Interface
//
// Contract:
//   Each concrete state implements only the events legal in that state and
//   calls ctx.transition_to(next_state) when changing state. Returning 0
//   signals an illegal protocol event for the current state.
//------------------------------------------------------------------------------
`ifndef LINK_STATE_BASE_SV
`define LINK_STATE_BASE_SV

typedef class link_fsm_ctx;

virtual class link_state_base extends uvm_object;

  function new(string name = "link_state_base");
    super.new(name);
  endfunction

  // Enum identifier for logging, coverage, and external queries
  pure virtual function link_state_id_e get_id();

  // Process one observed protocol event; return 1 if legal, 0 if illegal
  pure virtual function bit handle_event(link_fsm_ctx ctx, link_event_e ev);

endclass : link_state_base

`endif // LINK_STATE_BASE_SV
