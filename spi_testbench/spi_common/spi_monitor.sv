//----------------------------------------------------------
// Start Date: 8 Apr 2020
// Last Modified:
// Author: Milan Kubavat
//
// Description: spi monitor to monitor interface and
//              implement checks
//----------------------------------------------------------

class spi_monitor extends uvm_monitor;

  `uvm_component_utils(spi_monitor)

  virtual spi_interface spi_vif;
  spi_transaction       xtn;

  extern function new(string name = "spi_monitor", uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern task run_phase(uvm_phase phase);

endclass : spi_monitor

function spi_monitor::new(string name = "spi_monitor", uvm_component parent);
  super.new(name, parent);
endfunction : new

function void spi_monitor::build_phase(uvm_phase phase);
  super.build_phase(phase);
endfunction : build_phase

function void spi_monitor::connect_phase(uvm_phase phase);
  super.connect_phase(phase);
endfunction : connect_phase

// run phase
task spi_monitor::run_phase(uvm_phase phase);
  super.run_phase(phase);
  `uvm_info(get_full_name(), "Inside spi monitor run phase!!", UVM_LOW)
endtask : run_phase
