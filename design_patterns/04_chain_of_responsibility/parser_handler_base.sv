//------------------------------------------------------------------------------
// File        : parser_handler_base.sv
// Pattern     : Chain of Responsibility — Abstract Handler
//
// Contract:
//   Each handler inspects the shared parsed_pkt cursor/protocol fields via
//   can_handle(). If applicable, it extracts its header and advances cursor;
//   otherwise it skips transparently and forwards to next_handler.
//   Adding QinQ, IPv6, MPLS, or UDP is simply inserting a new handler node.
//------------------------------------------------------------------------------
`ifndef PARSER_HANDLER_BASE_SV
`define PARSER_HANDLER_BASE_SV

virtual class parser_handler_base extends uvm_object;

  protected parser_handler_base next_handler = null;

  function new(string name = "parser_handler_base");
    super.new(name);
  endfunction

  // Fluent chaining helper: a.set_next(b).set_next(c)
  function parser_handler_base set_next(parser_handler_base nxt);
    next_handler = nxt;
    return nxt;
  endfunction

  // Chain traversal: optionally parse this layer, then forward downstream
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
