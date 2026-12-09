`timescale 1ns/1ps
module accelerator_tb;
reg clk=0,reset=1,enable=0;
reg [31:0] A_bus=0,B_bus=0;
wire [127:0] result_bus;
mac_accelerator #(.DATA_WIDTH(8),.ACC_WIDTH(32),.NUM_PE(4))
    dut(clk,reset,enable,A_bus,B_bus,result_bus);
always #5 clk=~clk;
initial begin
    #10; reset=0; enable=1;
    A_bus={8'd3,8'd1,8'd4,8'd2};
    B_bus={8'd2,8'd5,8'd2,8'd3};
    #10;
    if (result_bus !== {32'd6,32'd5,32'd8,32'd6}) $fatal(1,"Lane mismatch");
    enable=0; #10;
    if (result_bus !== {32'd6,32'd5,32'd8,32'd6}) $fatal(1,"Enable hold failed");
    reset=1; #10;
    if (result_bus !== 128'd0) $fatal(1,"Reset failed");
    $display("PASS accelerator"); $finish;
end
endmodule
