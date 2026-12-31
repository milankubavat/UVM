//------------------------------------------------------------------------------
// File        : strategy_test.sv
// Pattern     : Strategy — Demonstration & Self-Verification Test
//
// Proves:
//   One unchanged strategy_scoreboard instance seamlessly switches between
//   three fundamentally different matching algorithms at runtime.
//------------------------------------------------------------------------------
`ifndef STRATEGY_TEST_SV
`define STRATEGY_TEST_SV

class strategy_test extends uvm_test;

  `uvm_component_utils(strategy_test)

  strategy_env env;

  function new(string name = "strategy_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = strategy_env::type_id::create("env", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    in_order_cmp_strategy in_ord;
    ooo_tag_cmp_strategy  ooo_tag;
    masked_cmp_strategy   masked;

    super.run_phase(phase);
    phase.raise_objection(this, "strategy pattern verification");

    // Scenario 1: Plug in strict FIFO In-Order strategy
    in_ord = in_order_cmp_strategy::type_id::create("in_ord");
    env.sb.set_strategy(in_ord);
    env.sb.push_expected(strategy_txn::make(0, 32'h1000, 32'hAAAA_0001));
    env.sb.push_expected(strategy_txn::make(1, 32'h1004, 32'hBBBB_0002));
    if (!env.sb.check_actual(strategy_txn::make(0, 32'h1000, 32'hAAAA_0001)) ||
        !env.sb.check_actual(strategy_txn::make(1, 32'h1004, 32'hBBBB_0002)) ||
        in_ord.match_cnt != 2 || in_ord.pending_count() != 0) begin
      `uvm_error("STRAT_TEST", "In-Order strategy failed expected matches")
    end

    // Scenario 2: Hot-swap to Out-of-Order Tag strategy on the SAME scoreboard
    // Responses arrive out of order (tags 2 -> 0 -> 1) and must still match.
    ooo_tag = ooo_tag_cmp_strategy::type_id::create("ooo_tag");
    env.sb.set_strategy(ooo_tag);
    env.sb.push_expected(strategy_txn::make(0, 32'h2000, 32'h1111_1111));
    env.sb.push_expected(strategy_txn::make(1, 32'h2004, 32'h2222_2222));
    env.sb.push_expected(strategy_txn::make(2, 32'h2008, 32'h3333_3333));
    if (!env.sb.check_actual(strategy_txn::make(2, 32'h2008, 32'h3333_3333)) ||
        !env.sb.check_actual(strategy_txn::make(0, 32'h2000, 32'h1111_1111)) ||
        !env.sb.check_actual(strategy_txn::make(1, 32'h2004, 32'h2222_2222)) ||
        ooo_tag.match_cnt != 3 || ooo_tag.pending_count() != 0) begin
      `uvm_error("STRAT_TEST", "Out-of-Order tag strategy failed expected matches")
    end

    // Scenario 3: Hot-swap to Masked strategy (ignore volatile lower 8 bits,
    // but still fail when protected upper 24 bits differ).
    masked = masked_cmp_strategy::type_id::create("masked");
    masked.data_mask = 32'hFFFF_FF00;
    env.sb.set_strategy(masked);
    env.sb.push_expected(strategy_txn::make(10, 32'h3000, 32'hCAFE_BA00));
    if (!env.sb.check_actual(strategy_txn::make(10, 32'h3000, 32'hCAFE_BAFF))) begin
      `uvm_error("STRAT_TEST", "Masked strategy failed to ignore masked-off lower bits")
    end
    env.sb.push_expected(strategy_txn::make(11, 32'h3004, 32'hDEAD_BE00));
    if (env.sb.check_actual(strategy_txn::make(11, 32'h3004, 32'hDEAD_FF00))) begin
      `uvm_error("STRAT_TEST", "Masked strategy failed to catch upper-bit mismatch")
    end

    `uvm_info("STRAT_TEST",
              $sformatf("Strategy pattern PASSED (in_ord=%0d, ooo=%0d, masked_ok=%0d, masked_caught=%0d)",
                        in_ord.match_cnt, ooo_tag.match_cnt, masked.match_cnt, masked.mismatch_cnt),
              UVM_LOW)

    phase.drop_objection(this, "strategy pattern verification done");
  endtask

endclass : strategy_test

`endif // STRATEGY_TEST_SV
