//------------------------------------------------------------------------------
// File        : spec_test.sv
// Pattern     : Specification — Demonstration & Self-Verification Test
//
// Proves:
//   Atomic domain predicates (is_vlan, is_jumbo, is_valid_crc) compose into
//   self-documenting, reusable filter rules via AND / OR / NOT combinators—
//   ideal for DUT drop-prediction, coverage gating, and selective scoreboarding.
//------------------------------------------------------------------------------
`ifndef SPEC_TEST_SV
`define SPEC_TEST_SV

class spec_test extends uvm_test;

  `uvm_component_utils(spec_test)

  function new(string name = "spec_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual task run_phase(uvm_phase phase);
    is_vlan_spec      is_vlan;
    is_jumbo_spec     is_jumbo;
    is_valid_crc_spec is_valid_crc;
    frame_spec_base   valid_jumbo_vlan;
    frame_spec_base   drop_candidate;
    spec_frame        corpus[$];
    int unsigned      valid_jumbo_vlan_cnt = 0;
    int unsigned      drop_cnt             = 0;

    super.run_phase(phase);
    phase.raise_objection(this, "specification predicate verification");

    is_vlan      = is_vlan_spec::type_id::create("is_vlan");
    is_jumbo     = is_jumbo_spec::type_id::create("is_jumbo");
    is_valid_crc = is_valid_crc_spec::type_id::create("is_valid_crc");

    // Compose high-level verification filters from atomic predicates:
    //   1. valid_jumbo_vlan : VLAN && Jumbo && ValidCRC (coverage/routing gate)
    //   2. drop_candidate   : !ValidCRC || Jumbo        (DUT drop predictor)
    valid_jumbo_vlan = is_vlan.and_with(is_jumbo).and_with(is_valid_crc);
    drop_candidate   = is_valid_crc.negated().or_with(is_jumbo);

    // 6-frame corpus exercising every combination of VLAN, Jumbo, and CRC error
    corpus.push_back(spec_frame::make("f0_std_ok",        1'b0, 12'd0,   128,  1'b0)); // neither
    corpus.push_back(spec_frame::make("f1_vlan_ok",       1'b1, 12'd10,  512,  1'b0)); // neither
    corpus.push_back(spec_frame::make("f2_jumbo_ok",      1'b0, 12'd0,   4096, 1'b0)); // drop only
    corpus.push_back(spec_frame::make("f3_vlan_jumbo_ok", 1'b1, 12'd20,  2048, 1'b0)); // BOTH
    corpus.push_back(spec_frame::make("f4_vlan_jumbo_er", 1'b1, 12'd20,  2048, 1'b1)); // drop only
    corpus.push_back(spec_frame::make("f5_std_crc_err",   1'b0, 12'd0,   64,   1'b1)); // drop only

    foreach (corpus[i]) begin
      if (valid_jumbo_vlan.is_satisfied_by(corpus[i])) valid_jumbo_vlan_cnt++;
      if (drop_candidate.is_satisfied_by(corpus[i]))   drop_cnt++;
    end

    if (valid_jumbo_vlan_cnt != 1 || drop_cnt != 4) begin
      `uvm_error("SPEC_TEST",
                 $sformatf("Unexpected filter counts: valid_jumbo_vlan=%0d (exp 1) drop=%0d (exp 4)",
                           valid_jumbo_vlan_cnt, drop_cnt))
    end else begin
      `uvm_info("SPEC_TEST",
                $sformatf("Specification pattern PASSED (valid_jumbo_vlan=%0d drop_candidates=%0d)",
                          valid_jumbo_vlan_cnt, drop_cnt),
                UVM_LOW)
    end

    phase.drop_objection(this, "specification predicate verification done");
  endtask

endclass : spec_test

`endif // SPEC_TEST_SV
