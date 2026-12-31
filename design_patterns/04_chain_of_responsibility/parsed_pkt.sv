//------------------------------------------------------------------------------
// File        : parsed_pkt.sv
// Pattern     : Chain of Responsibility (Multi-Layer Packet Parser)
// Description : Packet container incrementally populated by parser handlers.
//------------------------------------------------------------------------------
`ifndef PARSED_PKT_SV
`define PARSED_PKT_SV

class parsed_pkt extends uvm_object;

  `uvm_object_utils(parsed_pkt)

  byte unsigned raw_bytes[];
  int unsigned  cursor      = 0;
  bit [47:0]    dst_mac     = 48'h0;
  bit [47:0]    src_mac     = 48'h0;
  bit           has_vlan    = 1'b0;
  bit [11:0]    vlan_id     = 12'h0;
  bit [15:0]    ether_type  = 16'h0;
  bit           has_ipv4    = 1'b0;
  byte unsigned ipv4_proto  = 8'h0;
  int unsigned  payload_len = 0;
  string        stages_hit[$];

  function new(string name = "parsed_pkt");
    super.new(name);
  endfunction

endclass : parsed_pkt

`endif // PARSED_PKT_SV
