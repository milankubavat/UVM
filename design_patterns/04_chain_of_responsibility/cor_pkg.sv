//------------------------------------------------------------------------------
// File        : cor_pkg.sv
// Pattern     : Chain of Responsibility (Behavioral)
//
// Why this pattern in UVM?
//   Network/bus monitors frequently unpack packets with optional/variable
//   encapsulation headers (L2 -> optional 802.1Q VLAN -> optional IPv4/IPv6 ->
//   optional UDP/TCP -> Payload). Putting every branch in one giant unpack()
//   function becomes brittle. Linking modular handlers lets each layer parse
//   only what it recognizes and transparently forward everything else.
//
// Handler Chain:
//   raw bytes ─► l2_eth_parser ─► vlan_tag_parser ─► ipv4_hdr_parser ─► payload_parser
//                   (always)      (if 0x8100 only)    (if 0x0800 only)     (terminal)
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
