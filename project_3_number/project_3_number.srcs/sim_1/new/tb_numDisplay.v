`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/10/2025 02:44:09 PM
// Design Name: 
// Module Name: tb_numDisplay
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
module tb_numDisplay;
    reg A;
    reg B;
    reg C;
    reg D;
    wire a;
    wire b;
    wire c;
    wire d;
    wire e;
    wire f;
    wire g;
    
numDisplay dut (
.A(A),
.B(B),
.C(C),
.D(D),
.a(a),
.b(b),
.c(c),
.d(d),
.e(e),
.f(f),
.g(g)
);
initial begin
A=0; B=0; C=0; D=0;
#10
A=0; B=0; C=0; D=1;
#10
A=0; B=0; C=1; D=0;
#10
A=0; B=0; C=1; D=1;
#10
A=0; B=1; C=0; D=0;
#10
A=0; B=1; C=0; D=1;
#10
A=0; B=1; C=1; D=0;
#10
A=0; B=1; C=1; D=1;
#10
A=1; B=0; C=0; D=0;
#10
A=1; B=0; C=0; D=1;
#10
A=1; B=0; C=1; D=0;
#10
A=1; B=0; C=1; D=1;
#10
A=1; B=1; C=0; D=0;
#10
A=1; B=1; C=0; D=1;
#10
A=1; B=1; C=1; D=0;
#10
A=1; B=1; C=1; D=1;
#10
$finish;
end
endmodule
