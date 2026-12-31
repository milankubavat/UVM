//------------------------------------------------------------------------------
// File        : cor_pkg.sv
// Description : Package for 04_chain_of_responsibility UVM design pattern.
//------------------------------------------------------------------------------
`ifndef COR_PKG_SV
`define COR_PKG_SV

package cor_pkg;

  import uvm_pkg::*;
  `include "uvm_macros.svh"

  `include "parsed_pkt.sv"
  `include "parser_handler_base.sv"
  `include "l2_eth_parser.sv"
  `include "vlan_tag_parser.sv"
  `include "ipv4_hdr_parser.sv"
  `include "payload_parser.sv"
  `include "cor_test.sv"

endpackage : cor_pkg

`endif // COR_PKG_SV
