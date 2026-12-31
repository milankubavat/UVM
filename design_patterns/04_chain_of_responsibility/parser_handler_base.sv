//------------------------------------------------------------------------------
// File        : parser_handler_base.sv
// Pattern     : Chain of Responsibility
// Description : Abstract handler passing parsed_pkt along a linked chain of
//               layer-specific parsers.
//------------------------------------------------------------------------------
`ifndef PARSER_HANDLER_BASE_SV
`define PARSER_HANDLER_BASE_SV

virtual class parser_handler_base extends uvm_object;

  protected parser_handler_base next_handler = null;

  function new(string name = "parser_handler_base");
    super.new(name);
  endfunction

  function parser_handler_base set_next(parser_handler_base nxt);
    next_handler = nxt;
    return nxt;
  endfunction

  function void handle(parsed_pkt pkt);
    if (can_handle(pkt)) begin
      parse_layer(pkt);
    end
    if (next_handler != null) begin
      next_handler.handle(pkt);
    end
  endfunction

  pure virtual function bit  can_handle(parsed_pkt pkt);
  pure virtual function void parse_layer(parsed_pkt pkt);

endclass : parser_handler_base

`endif // PARSER_HANDLER_BASE_SV
