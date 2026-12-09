// Independent MAC lanes; no final reduction or memory controller.
module mac_accelerator #(
    parameter DATA_WIDTH = 8, parameter ACC_WIDTH = 32, parameter NUM_PE = 4
)(
    input wire clk, reset, enable,
    input wire [NUM_PE*DATA_WIDTH-1:0] A_bus, B_bus,
    output wire [NUM_PE*ACC_WIDTH-1:0] result_bus
);
genvar i;
generate
    for (i=0; i<NUM_PE; i=i+1) begin : PE_ARRAY
        param_mac #(.DATA_WIDTH(DATA_WIDTH), .ACC_WIDTH(ACC_WIDTH)) mac_inst (
            .clk(clk), .reset(reset), .enable(enable),
            .A(A_bus[i*DATA_WIDTH +: DATA_WIDTH]),
            .B(B_bus[i*DATA_WIDTH +: DATA_WIDTH]),
            .accumulator(result_bus[i*ACC_WIDTH +: ACC_WIDTH])
        );
    end
endgenerate
endmodule
