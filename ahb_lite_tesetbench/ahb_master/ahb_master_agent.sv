//----------------------------------------------------------
// Start Date: 10 Apr 2020
// Last Modified:
// Author: Milan Kubavat
//
// Description: master agent creates driver, monitor and sequencer
//----------------------------------------------------------

class ahb_master_agent extends uvm_agent;

  `uvm_component_utils(ahb_master_agent)

  ahb_master_driver    drv_h;
  ahb_master_sequencer seqr_h;
  ahb_master_cfg       m_cfg;

  extern function new(string name = "ahb_master_agent", uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
endclass : ahb_master_agent

function ahb_master_agent::new(string name = "ahb_master_agent", uvm_component parent);
  super.new(name, parent);
endfunction : new

function void ahb_master_agent::build_phase(uvm_phase phase);
  super.build_phase(phase);

  // fatal error if master cfg not found in config db
  if (!uvm_config_db#(ahb_master_cfg)::get(this, "", AHB_MASTER_CFG_KEY, m_cfg)) begin
    `uvm_fatal(get_full_name(), "Cannot get AGENT-CONFIG from configuration database!")
  end

  is_active = m_cfg.is_active;

  if (get_is_active() == UVM_ACTIVE) begin
    drv_h  = ahb_master_driver::type_id::create("drv_h", this);
    seqr_h = ahb_master_sequencer::type_id::create("seqr_h", this);
  end
endfunction : build_phase

function void ahb_master_agent::connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  if (get_is_active() == UVM_ACTIVE) begin
    drv_h.seq_item_port.connect(seqr_h.seq_item_export);
  end
endfunction : connect_phase
