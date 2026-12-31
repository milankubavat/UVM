//------------------------------------------------------------------------------
// File        : or_spec.sv
// Pattern     : Specification
// Description : Logical OR combinator of two frame specifications.
//------------------------------------------------------------------------------
`ifndef OR_SPEC_SV
`define OR_SPEC_SV

class or_spec extends frame_spec_base;

  `uvm_object_utils(or_spec)

  protected frame_spec_base lhs = null;
  protected frame_spec_base rhs = null;

  function new(string name = "or_spec");
    super.new(name);
  endfunction

  function void bind_operands(frame_spec_base a, frame_spec_base b);
    lhs = a;
    rhs = b;
  endfunction

  virtual function bit is_satisfied_by(spec_frame f);
    return ((lhs != null && lhs.is_satisfied_by(f)) ||
            (rhs != null && rhs.is_satisfied_by(f)));
  endfunction

endclass : or_spec

`endif // OR_SPEC_SV
