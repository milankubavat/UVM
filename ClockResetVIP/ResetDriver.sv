class ResetDriver extends uvm_driver#(uvm_sequence_item);
  `uvm_component_utils(ResetDriver)

  virtual ClockResetIf CR_Vif;
  ClockResetCfg        CR_Cfg;

  extern function new(string name, uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern task run_phase(uvm_phase phase);

endclass : ResetDriver


function ResetDriver::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new


function void ResetDriver::build_phase(uvm_phase phase);
  super.build_phase(phase);

  if (!uvm_config_db#(ClockResetCfg)::get(this, "", CR_CFG_KEY, CR_Cfg))
    `uvm_fatal("CFG/ERROR", "Failed to get CFG..")

  if (!uvm_config_db#(virtual ClockResetIf)::get(this, "", CR_VIF_KEY, CR_Vif))
    `uvm_fatal("VIF/ERROR", "Failed to get VIF..")
endfunction : build_phase


task ResetDriver::run_phase(uvm_phase phase);
  CR_Vif.reset <= !CR_Cfg.resetLevel;

  forever begin
    wait (CR_Cfg.resetAssert); // svlang-lint:waive SVL-CON-007 resetAssert is toggled externally by test/config

    repeat (CR_Cfg.cyclesBeforeReset)
      @(CR_Vif.DrvCb);

    CR_Vif.reset <= CR_Cfg.resetLevel;

    repeat (CR_Cfg.cyclesOnReset)
      @(CR_Vif.DrvCb);

    CR_Vif.reset <= !CR_Cfg.resetLevel;
    wait (!CR_Cfg.resetAssert); // svlang-lint:waive SVL-CON-007 resetAssert is toggled externally by test/config
  end
endtask : run_phase


