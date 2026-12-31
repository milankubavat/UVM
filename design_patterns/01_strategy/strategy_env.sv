//------------------------------------------------------------------------------
// File        : strategy_env.sv
// Pattern     : Strategy
// Description : UVM environment owning strategy_scoreboard.
//------------------------------------------------------------------------------
`ifndef STRATEGY_ENV_SV
`define STRATEGY_ENV_SV

class strategy_env extends uvm_env;

  `uvm_component_utils(strategy_env)

  strategy_scoreboard sb;

  function new(string name = "strategy_env", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    sb = strategy_scoreboard::type_id::create("sb", this);
  endfunction

endclass : strategy_env

`endif // STRATEGY_ENV_SV
