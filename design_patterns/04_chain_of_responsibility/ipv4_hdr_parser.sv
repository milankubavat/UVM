//------------------------------------------------------------------------------
// File        : ipv4_hdr_parser.sv
// Pattern     : Chain of Responsibility
// Description : Optional IPv4 header handler; activates only when
//               ether_type == 16'h0800.
//------------------------------------------------------------------------------
`ifndef IPV4_HDR_PARSER_SV
`define IPV4_HDR_PARSER_SV

class ipv4_hdr_parser extends parser_handler_base;

  `uvm_object_utils(ipv4_hdr_parser)

  function new(string name = "ipv4_hdr_parser");
    super.new(name);
  endfunction

  virtual function bit can_handle(parsed_pkt pkt);
    return (pkt.ether_type == 16'h0800 && (pkt.cursor + 20) <= pkt.raw_bytes.size());
  endfunction

  virtual function void parse_layer(parsed_pkt pkt);
    pkt.has_ipv4   = 1'b1;
    pkt.ipv4_proto = pkt.raw_bytes[pkt.cursor + 9]; // IPv4 protocol byte (e.g. 6=TCP, 17=UDP)
    pkt.cursor    += 20;
    pkt.stages_hit.push_back("IPV4");
  endfunction

endclass : ipv4_hdr_parser

`endif // IPV4_HDR_PARSER_SV
