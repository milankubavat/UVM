//----------------------------------------------------------
// Start Date: 8 Apr 2020
// Last Modified:
// Author: Milan Kubavat
//
// Description: master agent creates driver and sequencer
//----------------------------------------------------------

class spi_master_agent extends uvm_agent;

  `uvm_component_utils(spi_master_agent)

  spi_master_driver    drv_h;
  spi_master_sequencer seqr_h;
  spi_master_cfg       m_cfg;

  extern function new(string name = "spi_master_agent", uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
endclass : spi_master_agent

function spi_master_agent::new(string name = "spi_master_agent", uvm_component parent);
  super.new(name, parent);
endfunction : new

function void spi_master_agent::build_phase(uvm_phase phase);
  super.build_phase(phase);

  // fatal error if master cfg not found in config db
  if (!uvm_config_db#(spi_master_cfg)::get(this, "", SPI_MASTER_CFG_KEY, m_cfg)) begin
    `uvm_fatal(get_full_name(), "Cannot get AGENT-CONFIG from configuration database!")
  end

  is_active = m_cfg.is_active;

  if (get_is_active() == UVM_ACTIVE) begin
    drv_h  = spi_master_driver::type_id::create("drv_h", this);
    seqr_h = spi_master_sequencer::type_id::create("seqr_h", this);
  end
endfunction : build_phase

function void spi_master_agent::connect_phase(uvm_phase phase);
  super.connect_phase(phase);
  if (get_is_active() == UVM_ACTIVE) begin
    drv_h.seq_item_port.connect(seqr_h.seq_item_export);
  end
endfunction : connect_phase
