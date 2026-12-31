//------------------------------------------------------------------------------
// File        : codec_decorator_base.sv
// Pattern     : Decorator — Abstract Decorator
//
// Role:
//   Inherits from codec_base (IS-A codec) AND holds a handle to another
//   codec_base (HAS-A codec), enabling arbitrary runtime nesting.
//------------------------------------------------------------------------------
`ifndef CODEC_DECORATOR_BASE_SV
`define CODEC_DECORATOR_BASE_SV

virtual class codec_decorator_base extends codec_base;

  // Next layer down in the decorator stack
  protected codec_base inner = null;

  function new(string name = "codec_decorator_base");
    super.new(name);
  endfunction

  function void wrap(codec_base target);
    inner = target;
  endfunction

endclass : codec_decorator_base

`endif // CODEC_DECORATOR_BASE_SV
