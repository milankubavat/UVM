//------------------------------------------------------------------------------
// File        : ooo_tag_cmp_strategy.sv
// Pattern     : Strategy
// Description : Out-of-order comparison strategy matching by transaction tag.
//------------------------------------------------------------------------------
`ifndef OOO_TAG_CMP_STRATEGY_SV
`define OOO_TAG_CMP_STRATEGY_SV

class ooo_tag_cmp_strategy extends cmp_strategy_base;

  `uvm_object_utils(ooo_tag_cmp_strategy)

  protected strategy_txn exp_by_tag[int unsigned];

  function new(string name = "ooo_tag_cmp_strategy");
    super.new(name);
  endfunction

  virtual function void add_expected(strategy_txn exp_item);
    exp_by_tag[exp_item.tag] = exp_item;
  endfunction

  virtual function bit check_actual(strategy_txn act_item);
    strategy_txn exp_item;
    if (!exp_by_tag.exists(act_item.tag)) begin
      mismatch_cnt++;
      return 1'b0;
    end
    exp_item = exp_by_tag[act_item.tag];
    exp_by_tag.delete(act_item.tag);
    if (exp_item.addr == act_item.addr && exp_item.data == act_item.data) begin
      match_cnt++;
      return 1'b1;
    end
    mismatch_cnt++;
    return 1'b0;
  endfunction

  virtual function int unsigned pending_count();
    return exp_by_tag.size();
  endfunction

endclass : ooo_tag_cmp_strategy

`endif // OOO_TAG_CMP_STRATEGY_SV
