class myreg extends uvm_reg;
  `uvm_object_utils(myreg)

  uvm_reg_field rf1;

  extern function new(string name = "myreg");
  extern function void build();

endclass : myreg


function myreg::new(string name = "myreg");
  super.new(name, 32'd32, UVM_NO_COVERAGE);
endfunction : new


function void myreg::build();
  rf1 = uvm_reg_field::type_id::create("rf1");
  rf1.configure(this, 32'd32, 32'd0, "RW", 1'b0, 32'h0, 1'b1, 1'b1, 1'b0);
endfunction : build


class reg_model extends uvm_reg_block;
  `uvm_object_utils(reg_model)

  myreg dreg0;
  myreg dreg1;

  extern function new(string name = "reg_model");
  extern function void build();

endclass : reg_model


function reg_model::new(string name = "reg_model");
  super.new(name, UVM_NO_COVERAGE);
endfunction : new


function void reg_model::build();
  // DUT Register 0 Configurations (byte offset 0x0 -> word addr 2'b00)
  dreg0 = myreg::type_id::create("dreg0");
  dreg0.build();
  dreg0.configure(this);
  dreg0.add_hdl_path_slice("dreg0", 32'd0, 32'd32);

  // DUT Register 1 Configurations (byte offset 0x4 -> word addr 2'b01)
  dreg1 = myreg::type_id::create("dreg1");
  dreg1.build();
  dreg1.configure(this);
  dreg1.add_hdl_path_slice("dreg1", 32'd0, 32'd32);

  // Name, Base, Number of Bytes, Endianness
  default_map = create_map("my_regmap", 32'h0, 32'd4, UVM_LITTLE_ENDIAN);

  default_map.add_reg(dreg0, 32'h0, "RW");
  default_map.add_reg(dreg1, 32'h4, "RW");
endfunction : build
