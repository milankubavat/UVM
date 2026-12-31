//------------------------------------------------------------------------------
// File        : strategy_scoreboard.sv
// Pattern     : Strategy
// Description : Reusable UVM scoreboard whose matching behavior is swapped at
//               runtime by plugging in any cmp_strategy_base subclass.
//------------------------------------------------------------------------------
`ifndef STRATEGY_SCOREBOARD_SV
`define STRATEGY_SCOREBOARD_SV

class strategy_scoreboard extends uvm_scoreboard;

  `uvm_component_utils(strategy_scoreboard)

  protected cmp_strategy_base strategy = null;

  function new(string name = "strategy_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void set_strategy(cmp_strategy_base new_strategy);
    strategy = new_strategy;
  endfunction

  function cmp_strategy_base get_strategy();
    return strategy;
  endfunction

  function void push_expected(strategy_txn exp_item);
    if (strategy == null) begin
      `uvm_fatal("STRAT_SB", "No comparison strategy attached to strategy_scoreboard")
    end
    strategy.add_expected(exp_item);
  endfunction

  function bit check_actual(strategy_txn act_item);
    if (strategy == null) begin
      `uvm_fatal("STRAT_SB", "No comparison strategy attached to strategy_scoreboard")
    end
    return strategy.check_actual(act_item);
  endfunction

  virtual function void check_phase(uvm_phase phase);
    super.check_phase(phase);
    if (strategy != null && strategy.pending_count() != 0) begin
      `uvm_error("STRAT_SB",
                 $sformatf("Scoreboard strategy '%s' has %0d unmatched pending items",
                           strategy.get_name(), strategy.pending_count()))
    end
  endfunction

endclass : strategy_scoreboard

`endif // STRATEGY_SCOREBOARD_SV
