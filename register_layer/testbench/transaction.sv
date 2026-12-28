class transaction extends uvm_sequence_item;
  `uvm_object_utils(transaction)

  bit        rw    = 1'b0; // 0 = Write, 1 = Read
  bit [1:0]  addr  = 2'b00;
  bit [31:0] wdata = 32'h0;
  bit [31:0] rdata = 32'h0;

  extern function new(string name = "transaction");
  extern function void do_copy(uvm_object rhs);
  extern function bit do_compare(uvm_object rhs, uvm_comparer comparer);
  extern function string convert2string();

endclass : transaction


function transaction::new(string name = "transaction");
  super.new(name);
endfunction : new


function void transaction::do_copy(uvm_object rhs);
  transaction rhs_tx;
  super.do_copy(rhs);
  if (!$cast(rhs_tx, rhs)) begin
    `uvm_fatal("TX", "Failed to cast rhs to transaction in do_copy")
  end
  rw    = rhs_tx.rw;
  addr  = rhs_tx.addr;
  wdata = rhs_tx.wdata;
  rdata = rhs_tx.rdata;
endfunction : do_copy


function bit transaction::do_compare(uvm_object rhs, uvm_comparer comparer);
  transaction rhs_tx;
  if (!$cast(rhs_tx, rhs)) begin
    return 1'b0;
  end
  return (super.do_compare(rhs, comparer) &&
          (rw    === rhs_tx.rw)    &&
          (addr  === rhs_tx.addr)  &&
          (wdata === rhs_tx.wdata) &&
          (rdata === rhs_tx.rdata));
endfunction : do_compare


function string transaction::convert2string();
  return $sformatf("rw=%0b addr=0x%0h wdata=0x%08h rdata=0x%08h", rw, addr, wdata, rdata);
endfunction : convert2string


class adapter extends uvm_reg_adapter;
  `uvm_object_utils(adapter)

  extern function new(string name = "adapter");
  extern virtual function uvm_sequence_item reg2bus(const ref uvm_reg_bus_op rw);
  extern virtual function void bus2reg(uvm_sequence_item bus_item, ref uvm_reg_bus_op rw);

endclass : adapter


function adapter::new(string name = "adapter");
  super.new(name);
  supports_byte_enable = 1'b0;
  provides_responses   = 1'b0;
endfunction : new


function uvm_sequence_item adapter::reg2bus(const ref uvm_reg_bus_op rw);
  transaction tx = transaction::type_id::create("tx");
  tx.rw    = (rw.kind == UVM_READ) ? 1'b1 : 1'b0;
  tx.addr  = rw.addr[3:2];
  tx.wdata = rw.data[31:0];
  return tx;
endfunction : reg2bus


function void adapter::bus2reg(uvm_sequence_item bus_item, ref uvm_reg_bus_op rw);
  transaction tx;
  if (!$cast(tx, bus_item)) begin
    `uvm_fatal("ADAPTER", "Failed to cast bus_item to transaction")
  end
  rw.kind   = tx.rw ? UVM_READ : UVM_WRITE;
  rw.addr   = {tx.addr, 2'b00};
  rw.data   = tx.rw ? tx.rdata : tx.wdata;
  rw.status = UVM_IS_OK;
endfunction : bus2reg
