//------------------------------------------------------------------------------
// File        : spec_frame.sv
// Pattern     : Specification (Composable Verification Predicates)
// Description : Sample observed frame transaction evaluated by specifications.
//------------------------------------------------------------------------------
`ifndef SPEC_FRAME_SV
`define SPEC_FRAME_SV

class spec_frame extends uvm_object;

  `uvm_object_utils(spec_frame)

  bit          has_vlan    = 1'b0;
  bit [11:0]   vlan_id     = 12'd0;
  int unsigned length      = 64;
  bit          has_crc_err = 1'b0;

  function new(string name = "spec_frame");
    super.new(name);
  endfunction

  static function spec_frame make(
    string       lbl,
    bit          vlan,
    bit [11:0]   vid,
    int unsigned len,
    bit          crc_err
  );
    spec_frame f = spec_frame::type_id::create(lbl);
    f.has_vlan    = vlan;
    f.vlan_id     = vid;
    f.length      = len;
    f.has_crc_err = crc_err;
    return f;
  endfunction

endclass : spec_frame

`endif // SPEC_FRAME_SV
