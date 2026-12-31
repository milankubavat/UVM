//------------------------------------------------------------------------------
// File        : rx_peer.sv
// Pattern     : Mediator
// Description : RX buffer peer tracking occupancy and signaling high-watermark
//               backpressure and drain credit returns to the mediator.
//------------------------------------------------------------------------------
`ifndef RX_PEER_SV
`define RX_PEER_SV

class rx_peer extends flow_peer_base;

  `uvm_component_utils(rx_peer)

  int unsigned high_watermark = 2;
  int unsigned occupancy      = 0;
  int unsigned received_cnt   = 0;

  function new(string name = "rx_peer", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void accept_packet();
    occupancy++;
    received_cnt++;
    if (occupancy >= high_watermark && med != null) begin
      void'(med.notify(get_name(), PEER_EV_RX_HIGH_WM, occupancy));
    end
  endfunction

  function void drain_all();
    int unsigned drained = occupancy;
    occupancy = 0;
    if (med != null) begin
      void'(med.notify(get_name(), PEER_EV_RX_DRAINED, drained));
    end
  endfunction

endclass : rx_peer

`endif // RX_PEER_SV
