//------------------------------------------------------------------------------
// File        : and_spec.sv
// Pattern     : Specification
// Description : Logical AND combinator of two frame specifications.
//------------------------------------------------------------------------------
`ifndef AND_SPEC_SV
`define AND_SPEC_SV

class and_spec extends frame_spec_base;

  `uvm_object_utils(and_spec)

  protected frame_spec_base lhs = null;
  protected frame_spec_base rhs = null;

  function new(string name = "and_spec");
    super.new(name);
  endfunction

  function void bind_operands(frame_spec_base a, frame_spec_base b);
    lhs = a;
    rhs = b;
  endfunction

  virtual function bit is_satisfied_by(spec_frame f);
    return (lhs != null && rhs != null) &&
           lhs.is_satisfied_by(f) && rhs.is_satisfied_by(f);
  endfunction

endclass : and_spec

`endif // AND_SPEC_SV
