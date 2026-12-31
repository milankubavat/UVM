//------------------------------------------------------------------------------
// File        : strategy_pkg.sv
// Description : Package for 01_strategy UVM design pattern example.
//------------------------------------------------------------------------------
`ifndef STRATEGY_PKG_SV
`define STRATEGY_PKG_SV

package strategy_pkg;

  import uvm_pkg::*;
  `include "uvm_macros.svh"

  `include "strategy_txn.sv"
  `include "cmp_strategy_base.sv"
  `include "in_order_cmp_strategy.sv"
  `include "ooo_tag_cmp_strategy.sv"
  `include "masked_cmp_strategy.sv"
  `include "strategy_scoreboard.sv"
  `include "strategy_env.sv"
  `include "strategy_test.sv"

endpackage : strategy_pkg

`endif // STRATEGY_PKG_SV
