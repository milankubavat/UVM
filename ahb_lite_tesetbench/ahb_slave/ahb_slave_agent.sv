//----------------------------------------------------------
// Start Date: 10 Apr 2020
// Last Modified:
// Author: Milan Kubavat
//
// Description: ahb slave
//----------------------------------------------------------

class ahb_slave_agent extends uvm_agent;

  `uvm_component_utils(ahb_slave_agent)

  ahb_slave_driver    drv_h;
  ahb_slave_sequencer seqr_h;
  ahb_slave_cfg       cfg;

  extern function new(string name = "ahb_slave_agent", uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
endclass : ahb_slave_agent

function ahb_slave_agent::new(string name = "ahb_slave_agent", uvm_component parent);
  super.new(name, parent);
endfunction : new

function void ahb_slave_agent::build_phase(uvm_phase phase);
  super.build_phase(phase);

  // fatal error if slave cfg not found in config db
  if (!uvm_config_db#(ahb_slave_cfg)::get(this, "", AHB_SLAVE_CFG_KEY, cfg)) begin
    `uvm_fatal(get_full_name(), "Cannot get AGENT-CONFIG from configuration database!")
  end

  is_active = cfg.is_active;

  if (get_is_active() == UVM_ACTIVE) begin
    drv_h  = ahb_slave_driver::type_id::create("drv_h", this);
    seqr_h = ahb_slave_sequencer::type_id::create("seqr_h", this);
  end
endfunction : build_phase

function void ahb_slave_agent::connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  if (get_is_active() == UVM_ACTIVE) begin
    drv_h.seq_item_port.connect(seqr_h.seq_item_export);
  end
endfunction : connect_phase
