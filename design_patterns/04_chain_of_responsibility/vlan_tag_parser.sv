//------------------------------------------------------------------------------
// File        : vlan_tag_parser.sv
// Pattern     : Chain of Responsibility
// Description : Optional 802.1Q VLAN tag handler; activates only when
//               ether_type == 16'h8100 and transparently skips untagged frames.
//------------------------------------------------------------------------------
`ifndef VLAN_TAG_PARSER_SV
`define VLAN_TAG_PARSER_SV

class vlan_tag_parser extends parser_handler_base;

  `uvm_object_utils(vlan_tag_parser)

  function new(string name = "vlan_tag_parser");
    super.new(name);
  endfunction

  virtual function bit can_handle(parsed_pkt pkt);
    return (pkt.ether_type == 16'h8100 && (pkt.cursor + 4) <= pkt.raw_bytes.size());
  endfunction

  virtual function void parse_layer(parsed_pkt pkt);
    byte unsigned tci_hi = pkt.raw_bytes[pkt.cursor];
    byte unsigned tci_lo = pkt.raw_bytes[pkt.cursor + 1];
    pkt.has_vlan   = 1'b1;
    pkt.vlan_id    = {tci_hi[3:0], tci_lo};
    pkt.ether_type = {pkt.raw_bytes[pkt.cursor + 2], pkt.raw_bytes[pkt.cursor + 3]};
    pkt.cursor    += 4;
    pkt.stages_hit.push_back("VLAN");
  endfunction

endclass : vlan_tag_parser

`endif // VLAN_TAG_PARSER_SV
