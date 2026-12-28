`timescale 1ns/1ps

package ClockResetPkg;

  `include "uvm_macros.svh"

  import uvm_pkg::*;

  localparam string CR_CFG_KEY = "ClockResetCfg";
  localparam string CR_VIF_KEY = "ClockResetIf";

  `include "ClockResetCfg.sv"

  `include "ClockDriver.sv"
  `include "ClockMonitor.sv"
  `include "ClockAgent.sv"

  `include "ResetDriver.sv"
  `include "ResetMonitor.sv"
  `include "ResetAgent.sv"

  `include "ClockResetEnv.sv"

  `include "ClockResetBaseTest.sv"

endpackage : ClockResetPkg

