`timescale 1ns/1ps
module param_mac_tb;
reg clk=0,reset=1,enable=0;
reg [3:0] A=0,B=0;
wire [15:0] accumulator;
param_mac #(.DATA_WIDTH(4),.ACC_WIDTH(16)) dut(clk,reset,enable,A,B,accumulator);
always #5 clk=~clk;
task step;
input [3:0] a,b;
input [15:0] expected;
begin
    A=a; B=b; #10;
    if (accumulator !== expected) $fatal(1,"Expected %0d, got %0d",expected,accumulator);
end
endtask
initial begin
    #10; reset=0; enable=1;
    step(3,4,12); step(5,6,42);
    enable=0; step(7,8,42);
    enable=1; step(2,3,48);
    reset=1; #10;
    if (accumulator !== 0) $fatal(1,"Reset failed");
    $display("PASS parameterized MAC"); $finish;
end
endmodule
