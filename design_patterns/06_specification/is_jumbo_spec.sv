//------------------------------------------------------------------------------
// File        : is_jumbo_spec.sv
// Pattern     : Specification
// Description : Predicate matching jumbo frames (> 1522 bytes).
//------------------------------------------------------------------------------
`ifndef IS_JUMBO_SPEC_SV
`define IS_JUMBO_SPEC_SV

class is_jumbo_spec extends frame_spec_base;

  `uvm_object_utils(is_jumbo_spec)

  int unsigned threshold = 1522;

  function new(string name = "is_jumbo_spec");
    super.new(name);
  endfunction

  virtual function bit is_satisfied_by(spec_frame f);
    return (f.length > threshold);
  endfunction

endclass : is_jumbo_spec

`endif // IS_JUMBO_SPEC_SV
