//------------------------------------------------------------------------------
// File        : strategy_pkg.sv
// Pattern     : Strategy (Behavioral)
//
// Why this pattern in UVM?
//   A single scoreboard often needs to verify DUTs with different ordering or
//   field-matching semantics (strict FIFO, out-of-order AXI/PCIe tags, or
//   masked status/FCS fields). Hardcoding `if (mode == ...)` branches inside
//   the scoreboard violates Open/Closed and turns it into a monolith.
//
// Architecture:
//   strategy_scoreboard (Context)
//        │ delegates add_expected / check_actual / pending_count
//        ▼
//   cmp_strategy_base (Abstract Strategy)
//        ├── in_order_cmp_strategy  (strict FIFO queue)
//        ├── ooo_tag_cmp_strategy   (associative lookup by transaction tag)
//        └── masked_cmp_strategy    (bit-masked compare ignoring volatile bits)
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
