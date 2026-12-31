//------------------------------------------------------------------------------
// File        : checksum_decorator.sv
// Pattern     : Decorator — Concrete Decorator (Integrity Check Layer)
//
// DV Use Case:
//   Appends an integrity check (CRC/FCS/parity) on TX encode and verifies/
//   strips it on RX decode, catching single- or multi-bit wire corruptions.
//------------------------------------------------------------------------------
`ifndef CHECKSUM_DECORATOR_SV
`define CHECKSUM_DECORATOR_SV

class checksum_decorator extends codec_decorator_base;

  `uvm_object_utils(checksum_decorator)

  function new(string name = "checksum_decorator");
    super.new(name);
  endfunction

  // Simple rotate-and-XOR byte checksum over data[0 .. len-1]
  protected static function byte unsigned calc_chk(input byte unsigned data[], input int unsigned len);
    byte unsigned acc = 8'hA5;
    for (int unsigned i = 0; i < len; i++) begin
      acc = {acc[6:0], acc[7]} ^ data[i];
    end
    return acc;
  endfunction

  virtual function void encode(
    const ref byte unsigned in_bytes[],
    output byte unsigned    out_bytes[]
  );
    byte unsigned mid[];
    int unsigned  n;
    if (inner == null) `uvm_fatal("CHK_DEC", "inner codec is null")
    // Encode inner layers first, then append checksum over their output
    inner.encode(in_bytes, mid);
    n         = mid.size();
    out_bytes = new[n + 1];
    foreach (mid[i]) out_bytes[i] = mid[i];
    out_bytes[n] = calc_chk(mid, n);
  endfunction

  virtual function bit decode(
    const ref byte unsigned in_bytes[],
    output byte unsigned    out_bytes[]
  );
    byte unsigned stripped[];
    byte unsigned expected_chk;
    if (inner == null) `uvm_fatal("CHK_DEC", "inner codec is null")
    if (in_bytes.size() < 1) return 1'b0;
    // Verify trailing checksum before forwarding stripped payload inward
    expected_chk = calc_chk(in_bytes, in_bytes.size() - 1);
    if (in_bytes[in_bytes.size() - 1] !== expected_chk) begin
      return 1'b0;
    end
    stripped = new[in_bytes.size() - 1];
    for (int unsigned i = 0; i < stripped.size(); i++) begin
      stripped[i] = in_bytes[i];
    end
    return inner.decode(stripped, out_bytes);
  endfunction

endclass : checksum_decorator

`endif // CHECKSUM_DECORATOR_SV
