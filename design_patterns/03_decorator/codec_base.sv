//------------------------------------------------------------------------------
// File        : codec_base.sv
// Pattern     : Decorator — Component Interface
//
// Contract:
//   Both the core leaf (raw_codec) and every wrapper (codec_decorator_base)
//   implement this exact interface, so drivers/monitors talk to a single
//   codec_base handle regardless of how many layers are stacked underneath.
//------------------------------------------------------------------------------
`ifndef CODEC_BASE_SV
`define CODEC_BASE_SV

virtual class codec_base extends uvm_object;

  function new(string name = "codec_base");
    super.new(name);
  endfunction

  // Transform logical payload bytes into wire-ready encoded bytes
  pure virtual function void encode(
    const ref byte unsigned in_bytes[],
    output byte unsigned    out_bytes[]
  );

  // Reverse the transform and validate integrity; returns 0 on framing/CRC error
  pure virtual function bit decode(
    const ref byte unsigned in_bytes[],
    output byte unsigned    out_bytes[]
  );

endclass : codec_base

`endif // CODEC_BASE_SV
