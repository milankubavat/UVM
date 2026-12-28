`timescale 1ns/1ps

package tb_pkg;

  `include "uvm_macros.svh"
  import uvm_pkg::*;

  localparam string REG_VIF_KEY = "vif";

  `include "transaction.sv"
  `include "reg_model.sv"

  typedef uvm_sequencer#(transaction) sequencer;

  `include "driver.sv"
  `include "environment.sv"
  `include "test.sv"

endpackage : tb_pkg
