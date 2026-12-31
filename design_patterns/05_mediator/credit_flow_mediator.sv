//------------------------------------------------------------------------------
// File        : credit_flow_mediator.sv
// Pattern     : Mediator — Concrete Mediator
//
// Role:
//   Owns the cross-cutting coordination policy across TX, RX, and PWR peers:
//     - TX can only send when credits > 0, RX is not paused, AND power is on.
//     - RX high-watermark automatically throttles TX without RX knowing TX exists.
//     - Power gating stalls TX without PWR knowing TX or RX exist.
//   Changing the global policy (e.g., adding QoS priority credits) only edits
//   this one file—all peer components stay untouched.
//------------------------------------------------------------------------------
`ifndef CREDIT_FLOW_MEDIATOR_SV
`define CREDIT_FLOW_MEDIATOR_SV

class credit_flow_mediator extends flow_mediator_base;

  `uvm_component_utils(credit_flow_mediator)

  protected rx_peer rx_p      = null;
  int unsigned      credits   = 2;
  bit               rx_paused = 1'b0;
  bit               pwr_gated = 1'b0;

  function new(string name = "credit_flow_mediator", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // Bind all participating peers to this central hub during connect_phase
  function void register_peers(tx_peer tx, rx_peer rx, pwr_peer pwr);
    rx_p = rx;
    tx.set_mediator(this);
    rx.set_mediator(this);
    pwr.set_mediator(this);
  endfunction

  virtual function bit notify(string sender, peer_event_e ev, int unsigned arg = 0);
    case (ev)
      PEER_EV_TX_REQ: begin
        // Centralized gate: honors power domain, RX backpressure, and credits
        if (pwr_gated || rx_paused || credits == 0) begin
          `uvm_info("MEDIATOR",
                    $sformatf("Stalling %s pkt=%0d (credits=%0d rx_paused=%0b pwr_gated=%0b)",
                              sender, arg, credits, rx_paused, pwr_gated),
                    UVM_MEDIUM)
          return 1'b0;
        end
        credits--;
        if (rx_p != null) rx_p.accept_packet();
        return 1'b1;
      end
      PEER_EV_RX_HIGH_WM: begin
        rx_paused = 1'b1;
        return 1'b1;
      end
      PEER_EV_RX_DRAINED: begin
        credits  += arg;
        rx_paused = 1'b0;
        return 1'b1;
      end
      PEER_EV_PWR_GATE_ON: begin
        pwr_gated = 1'b1;
        return 1'b1;
      end
      PEER_EV_PWR_GATE_OFF: begin
        pwr_gated = 1'b0;
        return 1'b1;
      end
      default: return 1'b0;
    endcase
  endfunction

endclass : credit_flow_mediator

`endif // CREDIT_FLOW_MEDIATOR_SV
