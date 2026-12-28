class driver extends uvm_driver#(transaction);
  `uvm_component_utils(driver)

  virtual intf vif = null;

  extern function new(string name, uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern task run_phase(uvm_phase phase);

endclass : driver


function driver::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


function void driver::build_phase(uvm_phase phase);
  super.build_phase(phase);
  if (!uvm_config_db#(virtual intf)::get(this, "", REG_VIF_KEY, vif)) begin
    `uvm_fatal("DRV", "Cannot get virtual intf from uvm_config_db")
  end
endfunction : build_phase


task driver::run_phase(uvm_phase phase);
  super.run_phase(phase);
  wait (vif.reset_b === 1'b1);
  forever begin
    seq_item_port.get_next_item(req);
    @(posedge vif.clock);
    vif.rw    <= req.rw;
    vif.addr  <= req.addr;
    vif.wdata <= req.wdata;
    @(posedge vif.clock);
    if (req.rw) begin
      @(posedge vif.clock);
      req.rdata = vif.rdata;
    end
    `uvm_info("DRV", req.convert2string(), UVM_MEDIUM)
    seq_item_port.item_done();
  end
endtask : run_phase


class reg_seq extends uvm_sequence#(transaction);
  `uvm_object_utils(reg_seq)

  reg_model regmodel = null;

  extern function new(string name = "reg_seq");
  extern task body();

endclass : reg_seq


function reg_seq::new(string name = "reg_seq");
  super.new(name);
endfunction : new


task reg_seq::body();
  uvm_status_e   status;
  uvm_reg_data_t rdata;

  regmodel.dreg0.write(status, 32'hA5A5_1234, UVM_FRONTDOOR);
  regmodel.dreg1.write(status, 32'hDEAD_BEEF, UVM_FRONTDOOR);

  regmodel.dreg0.read(status, rdata, UVM_FRONTDOOR);
  if (rdata !== 32'hA5A5_1234)
    `uvm_error("REG_SEQ", $sformatf("dreg0 mismatch: got 0x%08h expected 0xA5A51234", rdata))
  else
    `uvm_info("REG_SEQ", $sformatf("dreg0 PASS: 0x%08h", rdata), UVM_LOW)

  regmodel.dreg1.read(status, rdata, UVM_FRONTDOOR);
  if (rdata !== 32'hDEAD_BEEF)
    `uvm_error("REG_SEQ", $sformatf("dreg1 mismatch: got 0x%08h expected 0xDEADBEEF", rdata))
  else
    `uvm_info("REG_SEQ", $sformatf("dreg1 PASS: 0x%08h", rdata), UVM_LOW)
endtask : body
