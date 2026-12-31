//------------------------------------------------------------------------------
// File        : flow_peer_base.sv
// Pattern     : Mediator
// Description : Base peer component holding only a mediator handle (zero
//               direct references to sibling peers).
//------------------------------------------------------------------------------
`ifndef FLOW_PEER_BASE_SV
`define FLOW_PEER_BASE_SV

virtual class flow_peer_base extends uvm_component;

  protected flow_mediator_base med = null;

  function new(string name = "flow_peer_base", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void set_mediator(flow_mediator_base m);
    med = m;
  endfunction

endclass : flow_peer_base

`endif // FLOW_PEER_BASE_SV
