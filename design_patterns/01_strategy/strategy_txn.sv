//------------------------------------------------------------------------------
// File        : strategy_txn.sv
// Pattern     : Strategy (Pluggable Scoreboard Comparison)
// Description : Simple transaction item carrying tag, address, and data.
//------------------------------------------------------------------------------
`ifndef STRATEGY_TXN_SV
`define STRATEGY_TXN_SV

class strategy_txn extends uvm_sequence_item;

  `uvm_object_utils(strategy_txn)

  int unsigned tag  = 0;
  bit [31:0]   addr = 32'h0;
  bit [31:0]   data = 32'h0;

  function new(string name = "strategy_txn");
    super.new(name);
  endfunction

  static function strategy_txn make(int unsigned t, bit [31:0] a, bit [31:0] d);
    strategy_txn item = strategy_txn::type_id::create($sformatf("txn_t%0d", t));
    item.tag  = t;
    item.addr = a;
    item.data = d;
    return item;
  endfunction

  virtual function void do_copy(uvm_object rhs);
    strategy_txn rhs_t;
    super.do_copy(rhs);
    if (!$cast(rhs_t, rhs)) `uvm_fatal("STRAT_TXN", "Failed to cast rhs in do_copy")
    tag  = rhs_t.tag;
    addr = rhs_t.addr;
    data = rhs_t.data;
  endfunction

  virtual function bit do_compare(uvm_object rhs, uvm_comparer comparer);
    strategy_txn rhs_t;
    if (!$cast(rhs_t, rhs)) return 1'b0;
    return super.do_compare(rhs, comparer) &&
           comparer.compare_field_int("tag", tag, rhs_t.tag, 32) &&
           comparer.compare_field("addr", addr, rhs_t.addr, 32) &&
           comparer.compare_field("data", data, rhs_t.data, 32);
  endfunction

  virtual function string convert2string();
    return $sformatf("txn[tag=%0d addr=0x%08h data=0x%08h]", tag, addr, data);
  endfunction

endclass : strategy_txn

`endif // STRATEGY_TXN_SV
