class ClockResetCfg extends uvm_object;
  `uvm_object_utils(ClockResetCfg)

  bit resetLevel = 1'b1;
  bit resetAssert;

  int unsigned cyclesBeforeReset;
  int unsigned cyclesOnReset;

  bit createClock = 1'b1;
  bit createReset = 1'b1;

  int unsigned periodHigh;
  int unsigned periodLow;

  extern function new(string name = "ClockResetCfg");
  extern function void clockFreq(int unsigned timePeriod = 10, int unsigned dutyCycle = 50);

endclass : ClockResetCfg


function ClockResetCfg::new(string name = "ClockResetCfg");
  super.new(name);
  clockFreq();
endfunction : new


function void ClockResetCfg::clockFreq(int unsigned timePeriod = 10, int unsigned dutyCycle = 50);
  periodHigh = (dutyCycle * timePeriod) / 100;
  periodLow  = timePeriod - periodHigh;
endfunction : clockFreq

