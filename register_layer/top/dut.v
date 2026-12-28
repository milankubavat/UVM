`timescale 1ns/1ps

module dut(
  input  logic        clock,
  input  logic        reset_b,
  input  logic        rw,
  input  logic [1:0]  addr,
  input  logic [31:0] wdata,
  output logic [31:0] rdata
);

  logic [31:0] dreg0;
  logic [31:0] dreg1;

  always_ff @(posedge clock or negedge reset_b) begin
    if (!reset_b) begin
      rdata <= 32'h0;
      dreg0 <= 32'h0;
      dreg1 <= 32'h0;
    end else begin
      if (rw) begin // Read
        if (addr == 2'b00)
          rdata <= dreg0;
        else if (addr == 2'b01)
          rdata <= dreg1;
        else
          rdata <= 32'hX;
      end else begin // Write
        if (addr == 2'b00)
          dreg0 <= wdata;
        if (addr == 2'b01)
          dreg1 <= wdata;
      end
    end
  end

endmodule : dut
