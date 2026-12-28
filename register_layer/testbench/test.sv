class test extends uvm_test;
  `uvm_component_utils(test)

  environment env;
  reg_seq     seq;

  extern function new(string name, uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern task run_phase(uvm_phase phase);

endclass : test


function test::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


function void test::build_phase(uvm_phase phase);
  super.build_phase(phase);
  env = environment::type_id::create("env", this);
  seq = reg_seq::type_id::create("seq");
endfunction : build_phase


function void test::connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  seq.regmodel = env.regmodel;
endfunction : connect_phase


task test::run_phase(uvm_phase phase);
  super.run_phase(phase);
  phase.phase_done.set_drain_time(this, 100ns);
  phase.raise_objection(this, "RAL register sequence active");
  seq.start(env.seqr);
  phase.drop_objection(this, "RAL register sequence complete");
endtask : run_phase
