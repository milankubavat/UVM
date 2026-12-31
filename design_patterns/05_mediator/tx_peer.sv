//------------------------------------------------------------------------------
// File        : tx_peer.sv
// Pattern     : Mediator
// Description : TX agent peer requesting send permission via the mediator.
//------------------------------------------------------------------------------
`ifndef TX_PEER_SV
`define TX_PEER_SV

class tx_peer extends flow_peer_base;

  `uvm_component_utils(tx_peer)

  int unsigned sent_cnt    = 0;
  int unsigned stalled_cnt = 0;

  function new(string name = "tx_peer", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function bit try_send_packet(int unsigned pkt_id);
    if (med == null) `uvm_fatal("TX_PEER", "Mediator handle is null")
    if (med.notify(get_name(), PEER_EV_TX_REQ, pkt_id)) begin
      sent_cnt++;
      return 1'b1;
    end
    stalled_cnt++;
    return 1'b0;
  endfunction

endclass : tx_peer

`endif // TX_PEER_SV
