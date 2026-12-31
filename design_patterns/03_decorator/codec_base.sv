//------------------------------------------------------------------------------
// File        : codec_base.sv
// Pattern     : Decorator (Stackable Packet Codec Pipeline)
// Description : Abstract encode/decode interface for stackable byte codecs.
//------------------------------------------------------------------------------
`ifndef CODEC_BASE_SV
`define CODEC_BASE_SV

virtual class codec_base extends uvm_object;

  function new(string name = "codec_base");
    super.new(name);
  endfunction

  pure virtual function void encode(
    const ref byte unsigned in_bytes[],
    output byte unsigned    out_bytes[]
  );

  pure virtual function bit decode(
    const ref byte unsigned in_bytes[],
    output byte unsigned    out_bytes[]
  );

endclass : codec_base

`endif // CODEC_BASE_SV
