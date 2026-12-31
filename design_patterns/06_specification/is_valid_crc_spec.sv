//------------------------------------------------------------------------------
// File        : is_valid_crc_spec.sv
// Pattern     : Specification
// Description : Predicate matching frames with valid CRC-32 FCS.
//------------------------------------------------------------------------------
`ifndef IS_VALID_CRC_SPEC_SV
`define IS_VALID_CRC_SPEC_SV

class is_valid_crc_spec extends frame_spec_base;

  `uvm_object_utils(is_valid_crc_spec)

  function new(string name = "is_valid_crc_spec");
    super.new(name);
  endfunction

  virtual function bit is_satisfied_by(spec_frame f);
    return !f.has_crc_err;
  endfunction

endclass : is_valid_crc_spec

`endif // IS_VALID_CRC_SPEC_SV
