//------------------------------------------------------------------------------
// File        : mediator_test.sv
// Pattern     : Mediator — Demonstration & Self-Verification Test
//
// Proves:
//   TX, RX, and PWR peers never import or reference each other, yet coordinate
//   credit exhaustion, RX high-watermark backpressure, credit return on drain,
//   and UPF-style power-gating cleanly through credit_flow_mediator.
//------------------------------------------------------------------------------
`ifndef MEDIATOR_TEST_SV
`define MEDIATOR_TEST_SV

class mediator_test extends uvm_test;

  `uvm_component_utils(mediator_test)

  credit_flow_mediator med;
  tx_peer              tx;
  rx_peer              rx;
  pwr_peer             pwr;

  function new(string name = "mediator_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    med = credit_flow_mediator::type_id::create("med", this);
    tx  = tx_peer::type_id::create("tx", this);
    rx  = rx_peer::type_id::create("rx", this);
    pwr = pwr_peer::type_id::create("pwr", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    med.register_peers(tx, rx, pwr);
  endfunction

  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    phase.raise_objection(this, "mediator flow/power coordination verification");

    // 1. Consume all 2 initial credits -> RX automatically signals HIGH_WM
    if (!tx.try_send_packet(1)) `uvm_error("MED_TEST", "Packet 1 should have been sent")
    if (!tx.try_send_packet(2)) `uvm_error("MED_TEST", "Packet 2 should have been sent")

    // 2. Next TX request stalls via mediator without TX ever inspecting RX
    if (tx.try_send_packet(3)) `uvm_error("MED_TEST", "Packet 3 should have stalled")

    // 3. RX drains and returns credits to mediator -> TX unblocks seamlessly
    rx.drain_all();
    if (!tx.try_send_packet(3)) `uvm_error("MED_TEST", "Packet 3 should succeed after RX drain")

    // 4. Power domain gates via mediator -> TX stalls even with free credits
    pwr.enter_low_power();
    if (tx.try_send_packet(4)) `uvm_error("MED_TEST", "Packet 4 should stall under power gate")
    pwr.exit_low_power();
    if (!tx.try_send_packet(4)) `uvm_error("MED_TEST", "Packet 4 should succeed after power wake")

    if (tx.sent_cnt != 4 || tx.stalled_cnt != 2 || rx.received_cnt != 4) begin
      `uvm_error("MED_TEST",
                 $sformatf("Unexpected counts: sent=%0d stalled=%0d rx=%0d",
                           tx.sent_cnt, tx.stalled_cnt, rx.received_cnt))
    end else begin
      `uvm_info("MED_TEST",
                $sformatf("Mediator pattern PASSED (sent=%0d stalled=%0d rx=%0d)",
                          tx.sent_cnt, tx.stalled_cnt, rx.received_cnt),
                UVM_LOW)
    end

    phase.drop_objection(this, "mediator flow/power coordination verification done");
  endtask

endclass : mediator_test

`endif // MEDIATOR_TEST_SV
