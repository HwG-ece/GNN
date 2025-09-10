module top ( x0_node0, x1_node0, x2_node0, x3_node0, 
x0_node1, x1_node1, x2_node1, x3_node1, 
x0_node2, x1_node2, x2_node2, x3_node2, 
x0_node3, x1_node3, x2_node3, x3_node3, 
w04, w14, w24, w34, 
w05, w15, w25, w35, 
w06, w16, w26, w36, 
w07, w17, w27, w37, 
w48, w58, w68, w78, 
w49, w59, w69, w79, 
out0_node0, out1_node0, 
out0_node1, out1_node1, 
out0_node2, out1_node2, 
out0_node3, out1_node3, 
in_ready, 
out10_ready_node0, out11_ready_node0, 
out10_ready_node1, out11_ready_node1, 
out10_ready_node2, out11_ready_node2, 
out10_ready_node3, out11_ready_node3, 
clk); 
 
input signed [4:0] x0_node0, x1_node0, x2_node0, x3_node0; 
input signed [4:0] x0_node1, x1_node1, x2_node1, x3_node1; 
input signed [4:0] x0_node2, x1_node2, x2_node2, x3_node2; 
input signed [4:0] x0_node3, x1_node3, x2_node3, x3_node3; 
input signed [4:0] w04, w14, w24, w34; 
input signed [4:0] w05, w15, w25, w35; 
input signed [4:0] w06, w16, w26, w36; 
input signed [4:0] w07, w17, w27, w37; 
input signed [4:0] w48, w58, w68, w78; 
input signed [4:0] w49, w59, w69, w79; 
input clk, in_ready; 
 
output signed [20:0] out0_node0, out1_node0; 
output signed [20:0] out0_node1, out1_node1; 
output signed [20:0] out0_node2, out1_node2; 
output signed [20:0] out0_node3, out1_node3; 

output out10_ready_node0, out11_ready_node0; 
output out10_ready_node1, out11_ready_node1; 
output out10_ready_node2, out11_ready_node2; 
output out10_ready_node3, out11_ready_node3; 

logic signed [6:0] x0_node0_gnn, x1_node0_gnn, x2_node0_gnn, x3_node0_gnn;
logic signed [6:0] x0_node1_gnn, x1_node1_gnn, x2_node1_gnn, x3_node1_gnn;
logic signed [6:0] x0_node2_gnn, x1_node2_gnn, x2_node2_gnn, x3_node2_gnn;
logic signed [6:0] x0_node3_gnn, x1_node3_gnn, x2_node3_gnn, x3_node3_gnn;

logic signed [12:0] y0_node0, y0_node1, y0_node2, y0_node3;
logic signed [12:0] y1_node0, y1_node1, y1_node2, y1_node3;
logic signed [12:0] y2_node0, y2_node1, y2_node2, y2_node3;
logic signed [12:0] y3_node0, y3_node1, y3_node2, y3_node3;


logic signed [12:0] z0_node0, z0_node1, z0_node2, z0_node3;
logic signed [12:0] z1_node0, z1_node1, z1_node2, z1_node3;
logic signed [12:0] z2_node0, z2_node1, z2_node2, z2_node3;
logic signed [12:0] z3_node0, z3_node1, z3_node2, z3_node3;

logic signed [14:0] a0_node0, a0_node1, a0_node2, a0_node3;
logic signed [14:0] a1_node0, a1_node1, a1_node2, a1_node3;
logic signed [14:0] a2_node0, a2_node1, a2_node2, a2_node3;
logic signed [14:0] a3_node0, a3_node1, a3_node2, a3_node3;

logic aggregate_x_ready;
always_ff @(posedge clk) begin
    aggregate_x_ready <= in_ready;
end
aggregation_layer #(.IN_WIDTH(5), .OUT_WIDTH(7)) 
    aggregate_x (.clk(clk),
                 .node0({x3_node0, x2_node0, x1_node0, x0_node0}),
                 .node1({x3_node1, x2_node1, x1_node1, x0_node1}),
                 .node2({x3_node2, x2_node2, x1_node2, x0_node2}),
                 .node3({x3_node3, x2_node3, x1_node3, x0_node3}),
                 .out_node0({x3_node0_gnn, x2_node0_gnn, x1_node0_gnn, x0_node0_gnn}),
                 .out_node1({x3_node1_gnn, x2_node1_gnn, x1_node1_gnn, x0_node1_gnn}),
                 .out_node2({x3_node2_gnn, x2_node2_gnn, x1_node2_gnn, x0_node2_gnn}),
                 .out_node3({x3_node3_gnn, x2_node3_gnn, x1_node3_gnn, x0_node3_gnn}),
                 .in_ready(in_ready));


logic y_node_ready;
always_ff @(posedge clk) begin
    y_node_ready <= aggregate_x_ready;
end
neuron #(
    .DATA_WIDTH(7)
) neuron0 [3:0]
(
    .clk(clk),
    .in_ready(aggregate_x_ready),

    .w04({w04, w05, w06, w07}),
    .w14({w14, w15, w16, w17}),
    .w24({w24, w25, w26, w27}),
    .w34({w34, w35, w36, w37}),

    .x0(x0_node0_gnn),
    .x1(x1_node0_gnn),
    .x2(x2_node0_gnn),
    .x3(x3_node0_gnn),

    .out0({y0_node0, y1_node0, y2_node0, y3_node0})
);

neuron #(
    .DATA_WIDTH(7)
) neuron1 [3:0]
(
    .clk(clk),
    .in_ready(aggregate_x_ready),

    .w04({w04, w05, w06, w07}),
    .w14({w14, w15, w16, w17}),
    .w24({w24, w25, w26, w27}),
    .w34({w34, w35, w36, w37}),

    .x0(x0_node1_gnn),
    .x1(x1_node1_gnn),
    .x2(x2_node1_gnn),
    .x3(x3_node1_gnn),

    .out0({y0_node1, y1_node1, y2_node1, y3_node1})
);

neuron #(
    .DATA_WIDTH(7)
) neuron2 [3:0]
(
    .clk(clk),
    .in_ready(aggregate_x_ready),

    .w04({w04, w05, w06, w07}),
    .w14({w14, w15, w16, w17}),
    .w24({w24, w25, w26, w27}),
    .w34({w34, w35, w36, w37}),

    .x0(x0_node2_gnn),
    .x1(x1_node2_gnn),
    .x2(x2_node2_gnn),
    .x3(x3_node2_gnn),

    .out0({y0_node2, y1_node2, y2_node2, y3_node2})
);

neuron #(
    .DATA_WIDTH(7)
) neuron3 [3:0]
(
    .clk(clk),
    .in_ready(aggregate_x_ready),

    .w04({w04, w05, w06, w07}),
    .w14({w14, w15, w16, w17}),
    .w24({w24, w25, w26, w27}),
    .w34({w34, w35, w36, w37}),

    .x0(x0_node3_gnn),
    .x1(x1_node3_gnn),
    .x2(x2_node3_gnn),
    .x3(x3_node3_gnn),

    .out0({y0_node3, y1_node3, y2_node3, y3_node3})
);

ReLu relu (.y4(y0_node0), .y5(y1_node0), .y6(y2_node0), .y7(y3_node0), .z4(z0_node0), .z5(z1_node0), .z6(z2_node0), .z7(z3_node0));
ReLu relu1 (.y4(y0_node1), .y5(y1_node1), .y6(y2_node1), .y7(y3_node1), .z4(z0_node1), .z5(z1_node1), .z6(z2_node1), .z7(z3_node1));
ReLu relu2 (.y4(y0_node2), .y5(y1_node2), .y6(y2_node2), .y7(y3_node2), .z4(z0_node2), .z5(z1_node2), .z6(z2_node2), .z7(z3_node2));
ReLu relu3 (.y4(y0_node3), .y5(y1_node3), .y6(y2_node3), .y7(y3_node3), .z4(z0_node3), .z5(z1_node3), .z6(z2_node3), .z7(z3_node3));

logic aggregate_a_ready;
always_ff @(posedge clk) begin
    aggregate_a_ready <= y_node_ready;
end
aggregation_layer #(.IN_WIDTH(13), .OUT_WIDTH(15)) 
    aggregate_a (.clk(clk),
                 .node0({z3_node0, z2_node0, z1_node0, z0_node0}),
                 .node1({z3_node1, z2_node1, z1_node1, z0_node1}),
                 .node2({z3_node2, z2_node2, z1_node2, z0_node2}),
                 .node3({z3_node3, z2_node3, z1_node3, z0_node3}),
                 .out_node0({a3_node0, a2_node0, a1_node0, a0_node0}),
                 .out_node1({a3_node1, a2_node1, a1_node1, a0_node1}),
                 .out_node2({a3_node2, a2_node2, a1_node2, a0_node2}),
                 .out_node3({a3_node3, a2_node3, a1_node3, a0_node3}),
                 .in_ready(y_node_ready));

neuron #(
    .DATA_WIDTH(15)
) neuron_out0 [1:0]
(
    .clk(clk),
    .in_ready(aggregate_a_ready),

    .w04({w48, w49}),
    .w14({w58, w59}),
    .w24({w68, w69}),
    .w34({w78, w79}),

    .x0(a0_node0),
    .x1(a1_node0),
    .x2(a2_node0),
    .x3(a3_node0),

    .out0({out0_node0, out1_node0}),
    .out0_ready({out10_ready_node0, out11_ready_node0})
);

neuron #(
    .DATA_WIDTH(15)
) neuron_out1 [1:0]
(
    .clk(clk),
    .in_ready(aggregate_a_ready),

    .w04({w48, w49}),
    .w14({w58, w59}),
    .w24({w68, w69}),
    .w34({w78, w79}),

    .x0(a0_node1),
    .x1(a1_node1),
    .x2(a2_node1),
    .x3(a3_node1),

    .out0({out0_node1, out1_node1}),
    .out0_ready({out10_ready_node1, out11_ready_node1})
);

neuron #(
    .DATA_WIDTH(15)
) neuron_out2 [1:0]
(
    .clk(clk),
    .in_ready(aggregate_a_ready),

    .w04({w48, w49}),
    .w14({w58, w59}),
    .w24({w68, w69}),
    .w34({w78, w79}),

    .x0(a0_node2),
    .x1(a1_node2),
    .x2(a2_node2),
    .x3(a3_node2),

    .out0({out0_node2, out1_node2}),
    .out0_ready({out10_ready_node2, out11_ready_node2})
);

neuron #(
    .DATA_WIDTH(15)
) neuron_out3 [1:0]
(
    .clk(clk),
    .in_ready(aggregate_a_ready),

    .w04({w48, w49}),
    .w14({w58, w59}),
    .w24({w68, w69}),
    .w34({w78, w79}),

    .x0(a0_node3),
    .x1(a1_node3),
    .x2(a2_node3),
    .x3(a3_node3),

    .out0({out0_node3, out1_node3}),
    .out0_ready({out10_ready_node3, out11_ready_node3})
);

endmodule