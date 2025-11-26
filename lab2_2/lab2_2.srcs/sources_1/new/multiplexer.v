`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/19/2025 06:56:51 PM
// Design Name: 
// Module Name: multiplexer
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

//Structural
module multiplexer(
    input i0, i1, i2, i3, s1, s0,
    output d
    );
    wire nots1, nots0, i0and, i1and, i2and, i3and;
    not int1(nots1, s1);
    not int2(nots0, s0);
    and val0(i0and, nots1, nots0, i0);
    and val1(i1and, nots1, s0, i1);
    and val2(i2and, s1, nots0, i2);
    and val3(i3and, s1, s0, i3);
    or out(d, i0and, i1and, i2and, i3and);
endmodule

//behavior
//module multiplexer(
//    input i0, i1, i2, i3, s1, s0,
//    output reg d
//    );
//    always @(*) begin
//    d=0;
//    case({s1,s0})
//    2'b00: d = i0;
//    2'b01: d = i1;
//    2'b10: d = i2;
//    2'b11: d = i3;
//    endcase
//   end
// 
//endmodule
