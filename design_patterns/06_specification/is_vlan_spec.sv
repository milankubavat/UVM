//------------------------------------------------------------------------------
// File        : is_vlan_spec.sv
// Pattern     : Specification
// Description : Predicate matching VLAN-tagged frames (optionally a target VID).
//------------------------------------------------------------------------------
`ifndef IS_VLAN_SPEC_SV
`define IS_VLAN_SPEC_SV

class is_vlan_spec extends frame_spec_base;

  `uvm_object_utils(is_vlan_spec)

  bit        match_vid  = 1'b0;
  bit [11:0] target_vid = 12'd0;

  function new(string name = "is_vlan_spec");
    super.new(name);
  endfunction

  virtual function bit is_satisfied_by(spec_frame f);
    if (!f.has_vlan) return 1'b0;
    return (!match_vid || f.vlan_id == target_vid);
  endfunction

endclass : is_vlan_spec

`endif // IS_VLAN_SPEC_SV
