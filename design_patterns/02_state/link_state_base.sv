//------------------------------------------------------------------------------
// File        : link_state_base.sv
// Pattern     : State (OOP Protocol Link FSM)
// Description : Abstract base class for link protocol state objects.
//------------------------------------------------------------------------------
`ifndef LINK_STATE_BASE_SV
`define LINK_STATE_BASE_SV

typedef class link_fsm_ctx;

virtual class link_state_base extends uvm_object;

  function new(string name = "link_state_base");
    super.new(name);
  endfunction

  pure virtual function link_state_id_e get_id();
  pure virtual function bit handle_event(link_fsm_ctx ctx, link_event_e ev);

endclass : link_state_base

`endif // LINK_STATE_BASE_SV
