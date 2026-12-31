//------------------------------------------------------------------------------
// File        : l2_eth_parser.sv
// Pattern     : Chain of Responsibility
// Description : Layer-2 header handler parsing DA(6B), SA(6B), and Type(2B).
//------------------------------------------------------------------------------
`ifndef L2_ETH_PARSER_SV
`define L2_ETH_PARSER_SV

class l2_eth_parser extends parser_handler_base;

  `uvm_object_utils(l2_eth_parser)

  function new(string name = "l2_eth_parser");
    super.new(name);
  endfunction

  virtual function bit can_handle(parsed_pkt pkt);
    return (pkt.cursor == 0 && pkt.raw_bytes.size() >= 14);
  endfunction

  virtual function void parse_layer(parsed_pkt pkt);
    pkt.dst_mac = {pkt.raw_bytes[0], pkt.raw_bytes[1], pkt.raw_bytes[2],
                   pkt.raw_bytes[3], pkt.raw_bytes[4], pkt.raw_bytes[5]};
    pkt.src_mac = {pkt.raw_bytes[6], pkt.raw_bytes[7], pkt.raw_bytes[8],
                   pkt.raw_bytes[9], pkt.raw_bytes[10], pkt.raw_bytes[11]};
    pkt.ether_type = {pkt.raw_bytes[12], pkt.raw_bytes[13]};
    pkt.cursor     = 14;
    pkt.stages_hit.push_back("L2");
  endfunction

endclass : l2_eth_parser

`endif // L2_ETH_PARSER_SV
