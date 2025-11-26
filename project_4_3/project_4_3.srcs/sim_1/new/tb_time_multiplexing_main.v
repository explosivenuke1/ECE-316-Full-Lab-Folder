`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/21/2025 06:45:48 PM
// Design Name: 
// Module Name: tb_rising_edge_detector
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_time_multiplexing_main;

    reg clk;
    reg reset;
    reg [6:0] sw;
    wire slow_clk;
    wire [3:0] an;
    wire [7:0] binary_out;
    wire [6:0] sseg;

time_multiplexing_main u1(
.clk(clk),
.reset(reset),
.sw(sw),
.slow_clk(slow_clk),
.an(an),
.binary_out(binary_out),
.sseg(sseg)
);

initial
begin
clk = 0;
sw = 16'b0000000000000000;
reset = 1;

#100;
reset = 0;
sw = 16'b0011001000010000;
#100;
reset = 0;
sw = 16'b0111011001010100;
#100;
reset = 0;
sw = 16'b1011101010011000;
#100;
reset = 0;
sw = 16'b1111111011011100;


end

always
#5 clk = ~clk;

endmodule
