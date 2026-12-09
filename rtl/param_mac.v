// Unsigned MAC; accumulation wraps modulo 2**ACC_WIDTH.
module param_mac #(parameter DATA_WIDTH = 8, parameter ACC_WIDTH = 32)(
    input wire clk, reset, enable,
    input wire [DATA_WIDTH-1:0] A, B,
    output reg [ACC_WIDTH-1:0] accumulator
);
wire [2*DATA_WIDTH-1:0] product;
assign product = A * B;
always @(posedge clk) begin
    if (reset) accumulator <= 0;
    else if (enable) accumulator <= accumulator + product;
end
endmodule
