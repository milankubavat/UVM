//------------------------------------------------------------------------------
// File        : cmp_strategy_base.sv
// Pattern     : Strategy — Abstract Strategy Interface
//
// Contract:
//   Encapsulates *how* expected transactions are buffered and matched against
//   observed DUT outputs. Adding a new matching rule (e.g., fuzzy timestamp or
//   QoS per-channel FIFO) only requires adding a new subclass—zero edits to
//   strategy_scoreboard.
//------------------------------------------------------------------------------
`ifndef CMP_STRATEGY_BASE_SV
`define CMP_STRATEGY_BASE_SV

virtual class cmp_strategy_base extends uvm_object;

  int unsigned match_cnt    = 0;
  int unsigned mismatch_cnt = 0;

  function new(string name = "cmp_strategy_base");
    super.new(name);
  endfunction

  // Record a golden transaction predicted by the reference model
  pure virtual function void add_expected(strategy_txn exp_item);

  // Match an observed DUT output against stored expectations; returns 1 on match
  pure virtual function bit  check_actual(strategy_txn act_item);

  // Number of unmatched expected items still pending (verified at check_phase)
  pure virtual function int unsigned pending_count();

endclass : cmp_strategy_base

`endif // CMP_STRATEGY_BASE_SV
