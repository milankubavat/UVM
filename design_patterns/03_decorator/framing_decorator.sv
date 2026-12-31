//------------------------------------------------------------------------------
// File        : framing_decorator.sv
// Pattern     : Decorator — Concrete Decorator (Wire Delimiter Layer)
//
// DV Use Case:
//   Models wire-level packet boundaries (SOF/EOF, HDLC flags, or XGMII /S/ &
//   /T/ control delimiters) added as the outermost layer around scrambled data.
//------------------------------------------------------------------------------
`ifndef FRAMING_DECORATOR_SV
`define FRAMING_DECORATOR_SV

class framing_decorator extends codec_decorator_base;

  `uvm_object_utils(framing_decorator)

  localparam byte unsigned SOF_BYTE = 8'h7E;
  localparam byte unsigned EOF_BYTE = 8'h7F;

  function new(string name = "framing_decorator");
    super.new(name);
  endfunction

  virtual function void encode(
    const ref byte unsigned in_bytes[],
    output byte unsigned    out_bytes[]
  );
    byte unsigned mid[];
    if (inner == null) `uvm_fatal("FRM_DEC", "inner codec is null")
    inner.encode(in_bytes, mid);
    out_bytes = new[mid.size() + 2];
    out_bytes[0] = SOF_BYTE;
    foreach (mid[i]) out_bytes[i + 1] = mid[i];
    out_bytes[mid.size() + 1] = EOF_BYTE;
  endfunction

  virtual function bit decode(
    const ref byte unsigned in_bytes[],
    output byte unsigned    out_bytes[]
  );
    byte unsigned inner_bytes[];
    if (inner == null) `uvm_fatal("FRM_DEC", "inner codec is null")
    // Reject malformed wire streams missing SOF or EOF delimiters
    if (in_bytes.size() < 2) return 1'b0;
    if (in_bytes[0] !== SOF_BYTE || in_bytes[in_bytes.size() - 1] !== EOF_BYTE) begin
      return 1'b0;
    end
    inner_bytes = new[in_bytes.size() - 2];
    for (int unsigned i = 0; i < inner_bytes.size(); i++) begin
      inner_bytes[i] = in_bytes[i + 1];
    end
    return inner.decode(inner_bytes, out_bytes);
  endfunction

endclass : framing_decorator

`endif // FRAMING_DECORATOR_SV
