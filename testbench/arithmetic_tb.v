`timescale 1ns/1ps
module arithmetic_tb;
reg A, B, Cin;
wire ya, yx, hs, hc, fs, fc;
reg [1:0] expected;
integer i;
and_gate ga(A,B,ya);
xor_gate gx(A,B,yx);
half_adder ha(A,B,hs,hc);
full_adder fa(A,B,Cin,fs,fc);
initial begin
    for (i=0;i<8;i=i+1) begin
        {A,B,Cin}=i[2:0]; #10;
        expected = {1'b0,A}+{1'b0,B};
        if (ya !== (A&B) || yx !== (A^B) || {hc,hs} !== expected)
            $fatal(1,"Basic logic/half adder mismatch");
        expected = expected + {1'b0,Cin};
        if ({fc,fs} !== expected) $fatal(1,"Full adder mismatch");
    end
    $display("PASS arithmetic"); $finish;
end
endmodule
