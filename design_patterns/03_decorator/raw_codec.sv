//------------------------------------------------------------------------------
// File        : raw_codec.sv
// Pattern     : Decorator
// Description : Concrete identity pass-through base codec.
//------------------------------------------------------------------------------
`ifndef RAW_CODEC_SV
`define RAW_CODEC_SV

class raw_codec extends codec_base;

  `uvm_object_utils(raw_codec)

  function new(string name = "raw_codec");
    super.new(name);
  endfunction

  virtual function void encode(
    const ref byte unsigned in_bytes[],
    output byte unsigned    out_bytes[]
  );
    out_bytes = new[in_bytes.size()];
    foreach (in_bytes[i]) out_bytes[i] = in_bytes[i];
  endfunction

  virtual function bit decode(
    const ref byte unsigned in_bytes[],
    output byte unsigned    out_bytes[]
  );
    out_bytes = new[in_bytes.size()];
    foreach (in_bytes[i]) out_bytes[i] = in_bytes[i];
    return 1'b1;
  endfunction

endclass : raw_codec

`endif // RAW_CODEC_SV
