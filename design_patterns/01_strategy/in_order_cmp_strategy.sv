//------------------------------------------------------------------------------
// File        : in_order_cmp_strategy.sv
// Pattern     : Strategy — Concrete Strategy (Strict In-Order FIFO)
//
// DV Use Case:
//   Simple pipelines, FIFOs, and single-channel streams (e.g., Ethernet MAC,
//   UART, SPI) where responses must emerge in exact submission order.
//------------------------------------------------------------------------------
`ifndef IN_ORDER_CMP_STRATEGY_SV
`define IN_ORDER_CMP_STRATEGY_SV

class in_order_cmp_strategy extends cmp_strategy_base;

  `uvm_object_utils(in_order_cmp_strategy)

  protected strategy_txn exp_q[$];

  function new(string name = "in_order_cmp_strategy");
    super.new(name);
  endfunction

  virtual function void add_expected(strategy_txn exp_item);
    exp_q.push_back(exp_item);
  endfunction

  virtual function bit check_actual(strategy_txn act_item);
    strategy_txn exp_item;
    // Unexpected DUT output when no golden transaction was queued
    if (exp_q.size() == 0) begin
      mismatch_cnt++;
      return 1'b0;
    end
    // Strict head-of-line compare: reordering is treated as a mismatch
    exp_item = exp_q.pop_front();
    if (exp_item.tag == act_item.tag &&
        exp_item.addr == act_item.addr &&
        exp_item.data == act_item.data) begin
      match_cnt++;
      return 1'b1;
    end
    mismatch_cnt++;
    return 1'b0;
  endfunction

  virtual function int unsigned pending_count();
    return exp_q.size();
  endfunction

endclass : in_order_cmp_strategy

`endif // IN_ORDER_CMP_STRATEGY_SV
