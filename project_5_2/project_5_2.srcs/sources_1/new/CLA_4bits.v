`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/04/2025 07:30:17 PM
// Design Name: 
// Module Name: CLA_4bits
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


module CLA_4bits(
    input clk,
    input enable,
    input [3:0] A,
    input [3:0] B,
    input Cin,
    output [4:0] Q,
    output enable_led
    );
    wire [3:0] P;
    wire [3:0] G;
    wire [3:0] S;
    wire [4:0] C;
    wire [3:0] Sum;
    wire Cout;
    
    assign C[0] =  Cin;
    assign P[0] =  A[0] ^ B[0];
    assign G[0] =  A[0] & B[0];
    assign S[0] =  P[0] ^ C[0];
    
    assign P[1] =  A[1] ^ B[1];
    assign G[1] =  A[1] & B[1];
    assign S[1] =  P[1] ^ (G[0] | (P[0] & C[0]));
    
    assign P[2] =  A[2] ^ B[2];
    assign G[2] =  A[2] & B[2];
    assign S[2] =  P[2] ^ (G[1] | P[1] & (G[0] | P[0]&C[0])) ;
    
    assign P[3] =  A[3] ^ B[3];
    assign G[3] =  A[3] & B[3];
    assign S[3] =  P[3] ^ (G[2] | P[2] & (G[1] | P[1] & (G[0] | P[0] & C[0])));
    
    assign C[4] =  G[3] | (P[3] & (G[2] | P[2] & (G[1] | P[1] & (G[0] | P[0] & C[0]))));
    register_logic R0 (.clk(clk), .enable(enable), .Data({C[4], S}), .Q(Q));     
    assign enable_led = enable;

endmodule
