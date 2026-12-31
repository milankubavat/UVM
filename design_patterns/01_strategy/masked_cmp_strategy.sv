//------------------------------------------------------------------------------
// File        : masked_cmp_strategy.sv
// Pattern     : Strategy — Concrete Strategy (Bit-Masked Comparison)
//
// DV Use Case:
//   DUTs that overwrite specific bit-fields in flight (e.g., volatile status
//   flags, hardware-inserted timestamps, or regenerated checksum/FCS bytes)
//   while all remaining payload bits must match strictly.
//------------------------------------------------------------------------------
`ifndef MASKED_CMP_STRATEGY_SV
`define MASKED_CMP_STRATEGY_SV

class masked_cmp_strategy extends cmp_strategy_base;

  `uvm_object_utils(masked_cmp_strategy)

  // Only bits set to 1 in data_mask are compared; 0-bits are don't-care
  bit [31:0]             data_mask = 32'hFFFF_FF00;
  protected strategy_txn exp_q[$];

  function new(string name = "masked_cmp_strategy");
    super.new(name);
  endfunction

  virtual function void add_expected(strategy_txn exp_item);
    exp_q.push_back(exp_item);
  endfunction

  virtual function bit check_actual(strategy_txn act_item);
    strategy_txn exp_item;
    if (exp_q.size() == 0) begin
      mismatch_cnt++;
      return 1'b0;
    end
    exp_item = exp_q.pop_front();
    if (exp_item.addr == act_item.addr &&
        ((exp_item.data & data_mask) == (act_item.data & data_mask))) begin
      match_cnt++;
      return 1'b1;
    end
    mismatch_cnt++;
    return 1'b0;
  endfunction

  virtual function int unsigned pending_count();
    return exp_q.size();
  endfunction

endclass : masked_cmp_strategy

`endif // MASKED_CMP_STRATEGY_SV
