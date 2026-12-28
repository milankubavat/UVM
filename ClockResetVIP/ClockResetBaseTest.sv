class ClockResetBaseTest extends uvm_test;
  `uvm_component_utils(ClockResetBaseTest)

  ClockResetEnv CR_Env;
  ClockResetCfg CR_Cfg;

  extern function new(string name, uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern task run_phase(uvm_phase phase);

endclass : ClockResetBaseTest


function ClockResetBaseTest::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


function void ClockResetBaseTest::build_phase(uvm_phase phase);
  super.build_phase(phase);
  CR_Cfg = ClockResetCfg::type_id::create("CR_Cfg");
  uvm_config_db#(ClockResetCfg)::set(this, "*", CR_CFG_KEY, CR_Cfg);

  CR_Env = ClockResetEnv::type_id::create("CR_Env", this);
endfunction : build_phase


task ClockResetBaseTest::run_phase(uvm_phase phase);
  super.run_phase(phase);
  phase.phase_done.set_drain_time(this, 100ns);
  phase.raise_objection(this, "ClockResetBaseTest active");
  phase.drop_objection(this, "ClockResetBaseTest complete");
endtask : run_phase


