//------------------------------------------------------------------------------
// File        : flow_mediator_base.sv
// Pattern     : Mediator — Abstract Mediator Interface
//
// Contract:
//   Single narrow notification channel through which decoupled peers report
//   state changes (send requests, buffer watermarks, power gating) without
//   ever holding references to one another.
//------------------------------------------------------------------------------
`ifndef FLOW_MEDIATOR_BASE_SV
`define FLOW_MEDIATOR_BASE_SV

virtual class flow_mediator_base extends uvm_component;

  function new(string name = "flow_mediator_base", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // Peers emit events here; mediator applies global policy and returns grant/ack
  pure virtual function bit notify(string sender, peer_event_e ev, int unsigned arg = 0);

endclass : flow_mediator_base

`endif // FLOW_MEDIATOR_BASE_SV
