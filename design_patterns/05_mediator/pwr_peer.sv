//------------------------------------------------------------------------------
// File        : pwr_peer.sv
// Pattern     : Mediator
// Description : Power-controller peer asserting/clearing low-power gating via
//               the mediator without coupling directly to TX or RX peers.
//------------------------------------------------------------------------------
`ifndef PWR_PEER_SV
`define PWR_PEER_SV

class pwr_peer extends flow_peer_base;

  `uvm_component_utils(pwr_peer)

  function new(string name = "pwr_peer", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void enter_low_power();
    if (med != null) void'(med.notify(get_name(), PEER_EV_PWR_GATE_ON));
  endfunction

  function void exit_low_power();
    if (med != null) void'(med.notify(get_name(), PEER_EV_PWR_GATE_OFF));
  endfunction

endclass : pwr_peer

`endif // PWR_PEER_SV
