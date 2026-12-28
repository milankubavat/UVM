class transaction extends uvm_sequence_item;
   `uvm_object_utils(transaction)

   bit        rw;     // 0 = Write, 1 = Read
   bit [1:0]  addr;
   bit [31:0] wdata;
   bit [31:0] rdata;

   function new(string name = "transaction");
      super.new(name);
   endfunction

   function string convert2string();
      return $sformatf("rw=%0b addr=0x%0h wdata=0x%08h rdata=0x%08h", rw, addr, wdata, rdata);
   endfunction
endclass


class adapter extends uvm_reg_adapter;
   `uvm_object_utils(adapter)

   function new(string name = "adapter");
      super.new(name);
      supports_byte_enable = 0;
      provides_responses   = 0;
   endfunction

   virtual function uvm_sequence_item reg2bus(const ref uvm_reg_bus_op rw);
      transaction tx = transaction::type_id::create("tx");
      tx.rw    = (rw.kind == UVM_READ) ? 1'b1 : 1'b0;
      tx.addr  = rw.addr[1:0];
      tx.wdata = rw.data[31:0];
      return tx;
   endfunction

   virtual function void bus2reg(uvm_sequence_item bus_item, ref uvm_reg_bus_op rw);
      transaction tx;
      if (!$cast(tx, bus_item)) begin
         `uvm_fatal("ADAPTER", "Failed to cast bus_item to transaction")
      end
      rw.kind   = tx.rw ? UVM_READ : UVM_WRITE;
      rw.addr   = tx.addr;
      rw.data   = tx.rw ? tx.rdata : tx.wdata;
      rw.status = UVM_IS_OK;
   endfunction
endclass
