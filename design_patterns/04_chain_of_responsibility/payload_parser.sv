//------------------------------------------------------------------------------
// File        : payload_parser.sv
// Pattern     : Chain of Responsibility
// Description : Terminal handler recording remaining payload byte count.
//------------------------------------------------------------------------------
`ifndef PAYLOAD_PARSER_SV
`define PAYLOAD_PARSER_SV

class payload_parser extends parser_handler_base;

  `uvm_object_utils(payload_parser)

  function new(string name = "payload_parser");
    super.new(name);
  endfunction

  virtual function bit can_handle(parsed_pkt pkt);
    return (pkt.cursor <= pkt.raw_bytes.size());
  endfunction

  virtual function void parse_layer(parsed_pkt pkt);
    pkt.payload_len = pkt.raw_bytes.size() - pkt.cursor;
    pkt.cursor      = pkt.raw_bytes.size();
    pkt.stages_hit.push_back("PAYLOAD");
  endfunction

endclass : payload_parser

`endif // PAYLOAD_PARSER_SV
