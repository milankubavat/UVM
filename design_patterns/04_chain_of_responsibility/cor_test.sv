//------------------------------------------------------------------------------
// File        : cor_test.sv
// Pattern     : Chain of Responsibility — Demonstration & Self-Verification
//
// Proves:
//   A single linked chain (L2 -> VLAN -> IPv4 -> PAYLOAD) handles 3 distinct
//   packet encapsulations cleanly—activating optional stages only when matched
//   and skipping unmatched layers without conditional spaghetti in the caller.
//------------------------------------------------------------------------------
`ifndef COR_TEST_SV
`define COR_TEST_SV

class cor_test extends uvm_test;

  `uvm_component_utils(cor_test)

  function new(string name = "cor_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual task run_phase(uvm_phase phase);
    l2_eth_parser   l2_p;
    vlan_tag_parser vlan_p;
    ipv4_hdr_parser ip_p;
    payload_parser  pay_p;
    parsed_pkt      pkt_arp;
    parsed_pkt      pkt_vlan_ip;
    parsed_pkt      pkt_ip;

    super.run_phase(phase);
    phase.raise_objection(this, "chain of responsibility parser verification");

    // Assemble reusable parser chain once: L2 -> VLAN -> IPv4 -> PAYLOAD
    l2_p   = l2_eth_parser::type_id::create("l2_p");
    vlan_p = vlan_tag_parser::type_id::create("vlan_p");
    ip_p   = ipv4_hdr_parser::type_id::create("ip_p");
    pay_p  = payload_parser::type_id::create("pay_p");
    void'(l2_p.set_next(vlan_p).set_next(ip_p).set_next(pay_p));

    // Case 1: Untagged ARP (14B L2 + 28B ARP = 42B) -> VLAN & IPv4 auto-skip
    pkt_arp = parsed_pkt::type_id::create("pkt_arp");
    pkt_arp.raw_bytes = new[42];
    pkt_arp.raw_bytes[12] = 8'h08;
    pkt_arp.raw_bytes[13] = 8'h06; // ARP EtherType
    l2_p.handle(pkt_arp);
    if (pkt_arp.has_vlan || pkt_arp.has_ipv4 || pkt_arp.payload_len != 28 || pkt_arp.stages_hit.size() != 2) begin
      `uvm_error("COR_TEST", "Untagged ARP chain traversal mismatch")
    end

    // Case 2: 802.1Q VLAN + IPv4 UDP (14B L2 + 4B VLAN + 20B IPv4 + 16B = 54B)
    // All 4 handlers activate in sequence and advance pkt.cursor cleanly.
    pkt_vlan_ip = parsed_pkt::type_id::create("pkt_vlan_ip");
    pkt_vlan_ip.raw_bytes = new[54];
    pkt_vlan_ip.raw_bytes[12] = 8'h81;
    pkt_vlan_ip.raw_bytes[13] = 8'h00; // 802.1Q TPID
    pkt_vlan_ip.raw_bytes[14] = 8'h01;
    pkt_vlan_ip.raw_bytes[15] = 8'h2C; // VID = 300 (0x12C)
    pkt_vlan_ip.raw_bytes[16] = 8'h08;
    pkt_vlan_ip.raw_bytes[17] = 8'h00; // Inner IPv4 EtherType
    pkt_vlan_ip.raw_bytes[27] = 8'd17; // IPv4 protocol = UDP (offset 18 + 9)
    l2_p.handle(pkt_vlan_ip);
    if (!pkt_vlan_ip.has_vlan || pkt_vlan_ip.vlan_id != 12'd300 ||
        !pkt_vlan_ip.has_ipv4 || pkt_vlan_ip.ipv4_proto != 8'd17 ||
        pkt_vlan_ip.payload_len != 16 || pkt_vlan_ip.stages_hit.size() != 4) begin
      `uvm_error("COR_TEST", "VLAN+IPv4 chain traversal mismatch")
    end

    // Case 3: Untagged IPv4 TCP (14B L2 + 20B IPv4 + 10B = 44B) -> VLAN skips
    pkt_ip = parsed_pkt::type_id::create("pkt_ip");
    pkt_ip.raw_bytes = new[44];
    pkt_ip.raw_bytes[12] = 8'h08;
    pkt_ip.raw_bytes[13] = 8'h00; // IPv4 EtherType
    pkt_ip.raw_bytes[23] = 8'd6;  // IPv4 protocol = TCP (offset 14 + 9)
    l2_p.handle(pkt_ip);
    if (pkt_ip.has_vlan || !pkt_ip.has_ipv4 || pkt_ip.ipv4_proto != 8'd6 ||
        pkt_ip.payload_len != 10 || pkt_ip.stages_hit.size() != 3) begin
      `uvm_error("COR_TEST", "Untagged IPv4 chain traversal mismatch")
    end

    `uvm_info("COR_TEST", "Chain of Responsibility PASSED (ARP=2 stages, VLAN+IPv4=4 stages, IPv4=3 stages)", UVM_LOW)
    phase.drop_objection(this, "chain of responsibility parser verification done");
  endtask

endclass : cor_test

`endif // COR_TEST_SV
