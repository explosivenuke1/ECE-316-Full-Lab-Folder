`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/04/2025 06:39:14 PM
// Design Name: 
// Module Name: tb_RCA_4bits
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_RCA_4bits;
    reg clk;
    reg enable;
    reg [3:0] A;
    reg [3:0] B;
    reg Cin;
    wire [4:0] Q;
    wire enable_led;
    RCA_4bits u1 (
    .clk(clk),
    .enable(enable),
    .A(A),
    .B(B),
    .Cin(Cin),
    .Q(Q),
    .enable_led(enable_led));
    
    initial
    begin
    clk = 0;
    enable = 1;
    A = 4'b0001;
    B = 4'b0101;
    Cin = 0;
    #100;
    A = 4'b0111;
    B = 4'b0111;
    Cin = 0;
    #100;
    A = 4'b1000;
    B = 4'b0111;
    Cin = 1;
    #100;
    A = 4'b1100;
    B = 4'b0100;
    Cin = 0;
    #100;
    A = 4'b1000;
    B = 4'b1000;
    Cin = 1;
    #100;
    A = 4'b1001;
    B = 4'b1010;
    Cin = 1;
    #100;
    A = 4'b1111;
    B = 4'b1111;
    Cin = 0;
    #100;
    
    end
    always
    #5 clk = ~clk;
    
endmodule
