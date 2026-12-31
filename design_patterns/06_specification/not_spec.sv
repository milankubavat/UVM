//------------------------------------------------------------------------------
// File        : not_spec.sv
// Pattern     : Specification
// Description : Logical NOT combinator inverting a frame specification.
//------------------------------------------------------------------------------
`ifndef NOT_SPEC_SV
`define NOT_SPEC_SV

class not_spec extends frame_spec_base;

  `uvm_object_utils(not_spec)

  protected frame_spec_base inner = null;

  function new(string name = "not_spec");
    super.new(name);
  endfunction

  function void bind_operand(frame_spec_base target);
    inner = target;
  endfunction

  virtual function bit is_satisfied_by(spec_frame f);
    return (inner != null) ? !inner.is_satisfied_by(f) : 1'b0;
  endfunction

endclass : not_spec

`endif // NOT_SPEC_SV
