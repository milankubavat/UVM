//------------------------------------------------------------------------------
// File        : codec_decorator_base.sv
// Pattern     : Decorator
// Description : Abstract decorator wrapping an inner codec_base handle.
//------------------------------------------------------------------------------
`ifndef CODEC_DECORATOR_BASE_SV
`define CODEC_DECORATOR_BASE_SV

virtual class codec_decorator_base extends codec_base;

  protected codec_base inner = null;

  function new(string name = "codec_decorator_base");
    super.new(name);
  endfunction

  function void wrap(codec_base target);
    inner = target;
  endfunction

endclass : codec_decorator_base

`endif // CODEC_DECORATOR_BASE_SV
