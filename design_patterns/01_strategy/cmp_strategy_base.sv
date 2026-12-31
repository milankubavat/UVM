//------------------------------------------------------------------------------
// File        : cmp_strategy_base.sv
// Pattern     : Strategy
// Description : Abstract scoreboard comparison strategy interface.
//------------------------------------------------------------------------------
`ifndef CMP_STRATEGY_BASE_SV
`define CMP_STRATEGY_BASE_SV

virtual class cmp_strategy_base extends uvm_object;

  int unsigned match_cnt    = 0;
  int unsigned mismatch_cnt = 0;

  function new(string name = "cmp_strategy_base");
    super.new(name);
  endfunction

  pure virtual function void add_expected(strategy_txn exp_item);
  pure virtual function bit  check_actual(strategy_txn act_item);
  pure virtual function int unsigned pending_count();

endclass : cmp_strategy_base

`endif // CMP_STRATEGY_BASE_SV
