`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/10/2025 02:13:30 PM
// Design Name: 
// Module Name: numDisplay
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

`timescale 1ns / 1ps
module numDisplay(
    input A,
    input B,
    input C,
    input D,
    output a,
    output b,
    output c,
    output d,
    output e,
    output f,
    output g,
    output AN0,
    output AN1,
    output AN2,
    output AN3
    );
    assign a = (A||!C)&&(A||!B||!D)&&(!A||B||C)&&(B||C||D);
    assign b = (A||B)&&(A||C||D)&&(A||!C||!D)&&(!A||B||C);
    assign c = (B||C)&&(A||!B)&&(A||B||!D);
    assign d = (B||C||D)&&(!A||B||C)&&(A||B||!C)&&(A||!C||D)&&(A||!B||C||!D);
    assign e = (B||C||D)&&(A||!C||D);
    assign f = (A||!B||D)&&(A||!B||C)&&(A||C||D)&&(!A||B||C);
    assign g = (A||!B||C)&&(!A||B||C)&&(A||B||!C)&&(A||!C||D);
    assign AN0 = 1;
    assign AN1 = 0;
    assign AN2 = 1;
    assign AN3 = 1;
endmodule
