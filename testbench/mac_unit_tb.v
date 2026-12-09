`timescale 1ns/1ps
module mac_unit_tb;
reg clk=0, reset=1;
reg [7:0] A=0,B=0;
wire [31:0] accumulator;
mac_unit dut(clk,reset,A,B,accumulator);
always #5 clk=~clk;
task step;
input [7:0] a,b;
input [31:0] expected;
begin
    A=a; B=b; #10;
    if (accumulator !== expected) $fatal(1,"Expected %0d, got %0d",expected,accumulator);
end
endtask
initial begin
    #10; reset=0;
    step(3,4,12); step(2,5,22); step(4,6,46);
    reset=1; #10;
    if (accumulator !== 0) $fatal(1,"Reset failed");
    reset=0;
    step(2,3,6); step(4,2,14); step(1,5,19);
    $display("PASS MAC"); $finish;
end
endmodule
