//------------------------------------------------------------------------------
// File        : decorator_test.sv
// Pattern     : Decorator
// Description : Dynamically stacks framing(scramble(checksum(raw))) and
//               verifies both bit-exact round-trip and corrupted-wire detection.
//------------------------------------------------------------------------------
`ifndef DECORATOR_TEST_SV
`define DECORATOR_TEST_SV

class decorator_test extends uvm_test;

  `uvm_component_utils(decorator_test)

  function new(string name = "decorator_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual task run_phase(uvm_phase phase);
    raw_codec          raw;
    checksum_decorator chk;
    scramble_decorator scr;
    framing_decorator  frm;
    codec_base         pipeline;
    byte unsigned      src_bytes[];
    byte unsigned      wire_bytes[];
    byte unsigned      decoded_bytes[];
    bit                ok;

    super.run_phase(phase);
    phase.raise_objection(this, "decorator codec pipeline verification");

    // Compose pipeline dynamically: framing(scramble(checksum(raw)))
    raw = raw_codec::type_id::create("raw");
    chk = checksum_decorator::type_id::create("chk");
    scr = scramble_decorator::type_id::create("scr");
    frm = framing_decorator::type_id::create("frm");
    chk.wrap(raw);
    scr.wrap(chk);
    frm.wrap(scr);
    pipeline = frm;

    src_bytes = new[8];
    for (int unsigned i = 0; i < 8; i++) src_bytes[i] = byte'(8'h10 + i[7:0]);

    // 1. Clean encode -> decode round-trip
    pipeline.encode(src_bytes, wire_bytes);
    if (wire_bytes.size() != 11) begin // 8 data + 1 checksum + 2 SOF/EOF
      `uvm_error("DEC_TEST", $sformatf("Expected 11 wire bytes, got %0d", wire_bytes.size()))
    end
    ok = pipeline.decode(wire_bytes, decoded_bytes);
    if (!ok || decoded_bytes.size() != src_bytes.size()) begin
      `uvm_error("DEC_TEST", "Clean decorator round-trip decode failed")
    end else begin
      foreach (src_bytes[i]) begin
        if (decoded_bytes[i] !== src_bytes[i]) begin
          `uvm_error("DEC_TEST", $sformatf("Byte %0d mismatch: exp=0x%02h act=0x%02h",
                                           i, src_bytes[i], decoded_bytes[i]))
        end
      end
    end

    // 2. Flip a scrambled payload byte on the wire -> checksum decorator must catch it
    wire_bytes[3] = wire_bytes[3] ^ 8'h01;
    if (pipeline.decode(wire_bytes, decoded_bytes)) begin
      `uvm_error("DEC_TEST", "Corrupted wire byte should have failed checksum decode")
    end

    `uvm_info("DEC_TEST", "Decorator pattern PASSED (3-layer round-trip + corruption detection)", UVM_LOW)
    phase.drop_objection(this, "decorator codec pipeline verification done");
  endtask

endclass : decorator_test

`endif // DECORATOR_TEST_SV
