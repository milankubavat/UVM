`timescale 1ns/1ps

interface intf(input logic clock, input logic reset_b);

  logic        rw;
  logic [1:0]  addr;
  logic [31:0] wdata;
  logic [31:0] rdata;

  clocking drvCb @(posedge clock);
    output rw;
    output addr;
    output wdata;
  endclocking : drvCb

  clocking monCb @(posedge clock);
    input rw;
    input addr;
    input wdata;
    input rdata;
  endclocking : monCb

endinterface : intf
