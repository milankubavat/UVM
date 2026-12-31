//------------------------------------------------------------------------------
// File        : flow_mediator_base.sv
// Pattern     : Mediator
// Description : Abstract mediator interface decoupling sibling UVM components.
//------------------------------------------------------------------------------
`ifndef FLOW_MEDIATOR_BASE_SV
`define FLOW_MEDIATOR_BASE_SV

virtual class flow_mediator_base extends uvm_component;

  function new(string name = "flow_mediator_base", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  pure virtual function bit notify(string sender, peer_event_e ev, int unsigned arg = 0);

endclass : flow_mediator_base

`endif // FLOW_MEDIATOR_BASE_SV
