//------------------------------------------------------------------------------
// File        : scramble_decorator.sv
// Pattern     : Decorator — Concrete Decorator (Scrambler / Encryption Layer)
//
// DV Use Case:
//   Models PCS scrambling (e.g., 64b/66b, PCIe LFSR) or MACsec payload
//   encryption applied transparently between framing and checksum layers.
//------------------------------------------------------------------------------
`ifndef SCRAMBLE_DECORATOR_SV
`define SCRAMBLE_DECORATOR_SV

class scramble_decorator extends codec_decorator_base;

  `uvm_object_utils(scramble_decorator)

  byte unsigned key = 8'h5C;

  function new(string name = "scramble_decorator");
    super.new(name);
  endfunction

  // Symmetric XOR transform (applying twice restores original bytes)
  protected function void apply_xor(const ref byte unsigned src[], output byte unsigned dst[]);
    dst = new[src.size()];
    foreach (src[i]) begin
      dst[i] = src[i] ^ byte'(key + i[7:0]);
    end
  endfunction

  virtual function void encode(
    const ref byte unsigned in_bytes[],
    output byte unsigned    out_bytes[]
  );
    byte unsigned mid[];
    if (inner == null) `uvm_fatal("SCR_DEC", "inner codec is null")
    inner.encode(in_bytes, mid);
    apply_xor(mid, out_bytes);
  endfunction

  virtual function bit decode(
    const ref byte unsigned in_bytes[],
    output byte unsigned    out_bytes[]
  );
    byte unsigned descrambled[];
    if (inner == null) `uvm_fatal("SCR_DEC", "inner codec is null")
    // Descramble first so inner layers (e.g., checksum) see original bytes
    apply_xor(in_bytes, descrambled);
    return inner.decode(descrambled, out_bytes);
  endfunction

endclass : scramble_decorator

`endif // SCRAMBLE_DECORATOR_SV
