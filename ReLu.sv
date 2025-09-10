module ReLu (y4, y5, y6, y7, z4, z5, z6, z7);

input signed [12:0] y4, y5, y6, y7;
output logic signed [12:0] z4, z5, z6, z7;


assign z4 = y4[12] ? 0 : y4[12:0];
assign z5 = y5[12] ? 0 : y5[12:0];
assign z6 = y6[12] ? 0 : y6[12:0];
assign z7 = y7[12] ? 0 : y7[12:0];


endmodule