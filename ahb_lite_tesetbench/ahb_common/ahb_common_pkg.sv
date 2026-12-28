//----------------------------------------------------------
// Start Date: 10 Apr 2020
// Last Modified:
// Author: Milan Kubavat
//
// Description: compiles common files for the tb
//----------------------------------------------------------

package ahb_common_pkg;

  `include "uvm_macros.svh"
  import uvm_pkg::*;

  localparam string AHB_VIF_KEY        = "ahb_interface";
  localparam string AHB_ENV_CFG_KEY    = "ahb_env_cfg";
  localparam string AHB_MASTER_CFG_KEY = "ahb_master_cfg";
  localparam string AHB_SLAVE_CFG_KEY  = "ahb_slave_cfg";

  `include "ahb_master_xtn.sv"
  `include "ahb_slave_xtn.sv"

endpackage : ahb_common_pkg
