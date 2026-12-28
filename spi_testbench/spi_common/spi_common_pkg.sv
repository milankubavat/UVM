//----------------------------------------------------------
// Start Date: 8 Apr 2020
// Last Modified:
// Author: Milan Kubavat
//
// Description: compiles common files to the tb
//----------------------------------------------------------

`timescale 1ns/1ps

package spi_common_pkg;

  `include "uvm_macros.svh"
  import uvm_pkg::*;

  localparam string SPI_VIF_KEY        = "spi_interface";
  localparam string SPI_ENV_CFG_KEY    = "spi_env_cfg";
  localparam string SPI_MASTER_CFG_KEY = "spi_master_cfg";
  localparam string SPI_SLAVE_CFG_KEY  = "spi_slave_cfg";

  `include "spi_transaction.sv"
  `include "spi_monitor.sv"

endpackage : spi_common_pkg
