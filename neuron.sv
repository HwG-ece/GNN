module neuron 
#(
    parameter DATA_WIDTH=5
)
(
    input clk,
    input in_ready,

    input signed [4:0] w04,
    input signed [4:0] w14,
    input signed [4:0] w24,
    input signed [4:0] w34,

    input signed [DATA_WIDTH-1:0] x0,
    input signed [DATA_WIDTH-1:0] x1,
    input signed [DATA_WIDTH-1:0] x2,
    input signed [DATA_WIDTH-1:0] x3,

    output logic signed [DATA_WIDTH+6-1:0] out0,
    output logic out0_ready
);
always_ff @(posedge clk) begin
    if (in_ready) begin
        out0 <= (w04*x0 + w14*x1 + w24*x2 + w34*x3);
        out0_ready <= 1;
    end
    else begin
        out0_ready <= 0;
    end
end
endmodule