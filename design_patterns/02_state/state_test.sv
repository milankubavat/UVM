//------------------------------------------------------------------------------
// File        : state_test.sv
// Pattern     : State — Demonstration & Self-Verification Test
//
// Proves:
//   1. Illegal events for the current state (LOCK_OK while IDLE) are rejected
//      locally by link_idle_state without corrupting FSM state.
//   2. Full link lifecycle traverses cleanly through separate state classes.
//------------------------------------------------------------------------------
`ifndef STATE_TEST_SV
`define STATE_TEST_SV

class state_test extends uvm_test;

  `uvm_component_utils(state_test)

  link_fsm_ctx fsm;

  function new(string name = "state_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    fsm = link_fsm_ctx::type_id::create("fsm", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    link_idle_state init_st;

    super.run_phase(phase);
    phase.raise_objection(this, "state pattern FSM verification");

    init_st = link_idle_state::type_id::create("init_idle");
    fsm.set_initial_state(init_st);

    // Negative check: LOCK_OK is only legal in TRAINING, never in IDLE
    if (fsm.dispatch_event(LINK_EV_LOCK_OK) || fsm.get_state_id() != LINK_ST_IDLE) begin
      `uvm_error("STATE_TEST", "LOCK_OK in IDLE should have been rejected")
    end

    // Positive lifecycle: IDLE -> TRAINING -> ACTIVE -> RECOVERY -> ACTIVE -> IDLE
    if (!fsm.dispatch_event(LINK_EV_TRAIN_REQ)  || fsm.get_state_id() != LINK_ST_TRAINING) `uvm_error("STATE_TEST", "Expected TRAINING")
    if (!fsm.dispatch_event(LINK_EV_LOCK_OK)    || fsm.get_state_id() != LINK_ST_ACTIVE)   `uvm_error("STATE_TEST", "Expected ACTIVE")
    if (!fsm.dispatch_event(LINK_EV_CRC_ERR)    || fsm.get_state_id() != LINK_ST_RECOVERY) `uvm_error("STATE_TEST", "Expected RECOVERY")
    if (!fsm.dispatch_event(LINK_EV_RECOVER_OK) || fsm.get_state_id() != LINK_ST_ACTIVE)   `uvm_error("STATE_TEST", "Expected ACTIVE after recovery")
    if (!fsm.dispatch_event(LINK_EV_RESET)      || fsm.get_state_id() != LINK_ST_IDLE)     `uvm_error("STATE_TEST", "Expected IDLE after reset")

    if (fsm.transition_cnt != 5 || fsm.illegal_ev_cnt != 1) begin
      `uvm_error("STATE_TEST",
                 $sformatf("Unexpected counts: transitions=%0d illegal=%0d",
                           fsm.transition_cnt, fsm.illegal_ev_cnt))
    end else begin
      `uvm_info("STATE_TEST",
                $sformatf("State pattern PASSED (transitions=%0d illegal_rejected=%0d)",
                          fsm.transition_cnt, fsm.illegal_ev_cnt),
                UVM_LOW)
    end

    phase.drop_objection(this, "state pattern FSM verification done");
  endtask

endclass : state_test

`endif // STATE_TEST_SV
