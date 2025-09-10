module aggregation_layer 
#(
    parameter IN_WIDTH=5,
    parameter OUT_WIDTH=7
)
(
    input clk,
    input in_ready,
    input signed [IN_WIDTH-1:0] node0 [3:0],
    input signed [IN_WIDTH-1:0] node1 [3:0],
    input signed [IN_WIDTH-1:0] node2 [3:0],
    input signed [IN_WIDTH-1:0] node3 [3:0],
    output logic signed [OUT_WIDTH-1:0] out_node0 [3:0],
    output logic signed [OUT_WIDTH-1:0] out_node1 [3:0],
    output logic signed [OUT_WIDTH-1:0] out_node2 [3:0],
    output logic signed [OUT_WIDTH-1:0] out_node3 [3:0]
);
    
    always_ff @(posedge clk) begin
        if (in_ready) begin
            out_node0[0] <= node0[0] + node1[0] + node2[0];
            out_node0[1] <= node0[1] + node1[1] + node2[1];
            out_node0[2] <= node0[2] + node1[2] + node2[2];
            out_node0[3] <= node0[3] + node1[3] + node2[3];
            out_node1[0] <= node0[0] + node1[0] + node3[0];
            out_node1[1] <= node0[1] + node1[1] + node3[1];
            out_node1[2] <= node0[2] + node1[2] + node3[2];
            out_node1[3] <= node0[3] + node1[3] + node3[3];
            out_node2[0] <= node0[0] + node2[0] + node3[0];
            out_node2[1] <= node0[1] + node2[1] + node3[1];
            out_node2[2] <= node0[2] + node2[2] + node3[2];
            out_node2[3] <= node0[3] + node2[3] + node3[3];
            out_node3[0] <= node1[0] + node2[0] + node3[0];
            out_node3[1] <= node1[1] + node2[1] + node3[1];
            out_node3[2] <= node1[2] + node2[2] + node3[2];
            out_node3[3] <= node1[3] + node2[3] + node3[3];
        end
    end

endmodule