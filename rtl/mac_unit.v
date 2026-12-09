module mac_unit(input wire clk, reset, input wire [7:0] A, B,
                output reg [31:0] accumulator);
wire [15:0] product;
assign product = A * B;
always @(posedge clk) begin
    if (reset) accumulator <= 0;
    else accumulator <= accumulator + product;
end
endmodule
