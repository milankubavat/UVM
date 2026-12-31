//------------------------------------------------------------------------------
// File        : frame_spec_base.sv
// Pattern     : Specification — Abstract Predicate & Fluent Combinator Base
//
// Contract:
//   Leaf predicates implement is_satisfied_by(f) for one atomic domain check.
//   The inherited combinators (and_with, or_with, negated) compose arbitrary
//   boolean trees that evaluate uniformly through the same frame_spec_base API.
//------------------------------------------------------------------------------
`ifndef FRAME_SPEC_BASE_SV
`define FRAME_SPEC_BASE_SV

typedef class and_spec;
typedef class or_spec;
typedef class not_spec;

virtual class frame_spec_base extends uvm_object;

  function new(string name = "frame_spec_base");
    super.new(name);
  endfunction

  // Core predicate evaluation against an observed transaction
  pure virtual function bit is_satisfied_by(spec_frame f);

  // Fluent combinator: returns (this AND other)
  function frame_spec_base and_with(frame_spec_base other);
    and_spec s = and_spec::type_id::create("and_spec");
    s.bind_operands(this, other);
    return s;
  endfunction

  // Fluent combinator: returns (this OR other)
  function frame_spec_base or_with(frame_spec_base other);
    or_spec s = or_spec::type_id::create("or_spec");
    s.bind_operands(this, other);
    return s;
  endfunction

  // Fluent combinator: returns (NOT this)
  function frame_spec_base negated();
    not_spec s = not_spec::type_id::create("not_spec");
    s.bind_operand(this);
    return s;
  endfunction

endclass : frame_spec_base

`endif // FRAME_SPEC_BASE_SV
