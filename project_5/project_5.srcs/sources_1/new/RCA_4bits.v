`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/04/2025 05:03:27 PM
// Design Name: 
// Module Name: RCA_4bits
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


module RCA_4bits(
    input clk,
    input enable,
    input [3:0] A,
    input [3:0] B,
    input Cin,
    output [4:0] Q,
    output enable_led
    );
    wire [2:0] Cout;
    wire [4:0] Data;

    full_adder f0 (.A(A[0]), .B(B[0]), .Cin(Cin), .S(Data[0]), .Cout(Cout[0]));
    full_adder f1 (.A(A[1]), .B(B[1]), .Cin(Cout[0]), .S(Data[1]), .Cout(Cout[1]));
    full_adder f2 (.A(A[2]), .B(B[2]), .Cin(Cout[1]), .S(Data[2]), .Cout(Cout[2]));
    full_adder f3 (.A(A[3]), .B(B[3]), .Cin(Cout[2]), .S(Data[3]), .Cout(Data[4]));
    register_logic R0 (.clk(clk), .enable(enable), .Data(Data), .Q(Q));     
    assign enable_led = enable;
    

     
endmodule
