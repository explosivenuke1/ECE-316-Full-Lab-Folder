// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Thu Nov  6 11:12:46 2025
// Host        : MSI running 64-bit major release  (build 9200)
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file {C:/Users/barre/OneDrive/Documents/ECE
//               316/project_5_2/project_5_2.sim/sim_1/synth/timing/xsim/tb_CLA_4bits_time_synth.v}
// Design      : CLA_4bits
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* NotValidForBitStream *)
module CLA_4bits
   (clk,
    enable,
    A,
    B,
    Cin,
    Q,
    enable_led);
  input clk;
  input enable;
  input [3:0]A;
  input [3:0]B;
  input Cin;
  output [4:0]Q;
  output enable_led;

  wire [3:0]A;
  wire [3:0]A_IBUF;
  wire [3:0]B;
  wire [3:0]B_IBUF;
  wire Cin;
  wire Cin_IBUF;
  wire [4:0]Q;
  wire [4:0]Q_OBUF;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire enable;
  wire enable_led;
  wire enable_led_OBUF;

initial begin
 $sdf_annotate("tb_CLA_4bits_time_synth.sdf",,,,"tool_control");
end
  IBUF \A_IBUF[0]_inst 
       (.I(A[0]),
        .O(A_IBUF[0]));
  IBUF \A_IBUF[1]_inst 
       (.I(A[1]),
        .O(A_IBUF[1]));
  IBUF \A_IBUF[2]_inst 
       (.I(A[2]),
        .O(A_IBUF[2]));
  IBUF \A_IBUF[3]_inst 
       (.I(A[3]),
        .O(A_IBUF[3]));
  IBUF \B_IBUF[0]_inst 
       (.I(B[0]),
        .O(B_IBUF[0]));
  IBUF \B_IBUF[1]_inst 
       (.I(B[1]),
        .O(B_IBUF[1]));
  IBUF \B_IBUF[2]_inst 
       (.I(B[2]),
        .O(B_IBUF[2]));
  IBUF \B_IBUF[3]_inst 
       (.I(B[3]),
        .O(B_IBUF[3]));
  IBUF Cin_IBUF_inst
       (.I(Cin),
        .O(Cin_IBUF));
  OBUF \Q_OBUF[0]_inst 
       (.I(Q_OBUF[0]),
        .O(Q[0]));
  OBUF \Q_OBUF[1]_inst 
       (.I(Q_OBUF[1]),
        .O(Q[1]));
  OBUF \Q_OBUF[2]_inst 
       (.I(Q_OBUF[2]),
        .O(Q[2]));
  OBUF \Q_OBUF[3]_inst 
       (.I(Q_OBUF[3]),
        .O(Q[3]));
  OBUF \Q_OBUF[4]_inst 
       (.I(Q_OBUF[4]),
        .O(Q[4]));
  register_logic R0
       (.A_IBUF(A_IBUF),
        .B_IBUF(B_IBUF),
        .Cin_IBUF(Cin_IBUF),
        .Q_OBUF(Q_OBUF),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .enable_led_OBUF(enable_led_OBUF));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  IBUF enable_IBUF_inst
       (.I(enable),
        .O(enable_led_OBUF));
  OBUF enable_led_OBUF_inst
       (.I(enable_led_OBUF),
        .O(enable_led));
endmodule

module register_logic
   (Q_OBUF,
    clk_IBUF_BUFG,
    enable_led_OBUF,
    Cin_IBUF,
    A_IBUF,
    B_IBUF);
  output [4:0]Q_OBUF;
  input clk_IBUF_BUFG;
  input enable_led_OBUF;
  input Cin_IBUF;
  input [3:0]A_IBUF;
  input [3:0]B_IBUF;

  wire [3:0]A_IBUF;
  wire [3:0]B_IBUF;
  wire C_43;
  wire Cin_IBUF;
  wire \Q[4]_i_1_n_0 ;
  wire [4:0]Q_OBUF;
  wire clk_IBUF_BUFG;
  wire enable_led_OBUF;
  wire [4:0]p_2_out;

  LUT3 #(
    .INIT(8'h96)) 
    \Q[0]_i_1 
       (.I0(Cin_IBUF),
        .I1(A_IBUF[0]),
        .I2(B_IBUF[0]),
        .O(p_2_out[0]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \Q[1]_i_1 
       (.I0(A_IBUF[0]),
        .I1(B_IBUF[0]),
        .I2(Cin_IBUF),
        .I3(A_IBUF[1]),
        .I4(B_IBUF[1]),
        .O(p_2_out[1]));
  LUT3 #(
    .INIT(8'h96)) 
    \Q[2]_i_1 
       (.I0(C_43),
        .I1(A_IBUF[2]),
        .I2(B_IBUF[2]),
        .O(p_2_out[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \Q[3]_i_1 
       (.I0(A_IBUF[2]),
        .I1(B_IBUF[2]),
        .I2(C_43),
        .I3(A_IBUF[3]),
        .I4(B_IBUF[3]),
        .O(p_2_out[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \Q[4]_i_1 
       (.I0(enable_led_OBUF),
        .O(\Q[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \Q[4]_i_2 
       (.I0(C_43),
        .I1(B_IBUF[2]),
        .I2(A_IBUF[2]),
        .I3(B_IBUF[3]),
        .I4(A_IBUF[3]),
        .O(p_2_out[4]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \Q[4]_i_3 
       (.I0(Cin_IBUF),
        .I1(B_IBUF[0]),
        .I2(A_IBUF[0]),
        .I3(B_IBUF[1]),
        .I4(A_IBUF[1]),
        .O(C_43));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(p_2_out[0]),
        .Q(Q_OBUF[0]),
        .R(\Q[4]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(p_2_out[1]),
        .Q(Q_OBUF[1]),
        .R(\Q[4]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(p_2_out[2]),
        .Q(Q_OBUF[2]),
        .R(\Q[4]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(p_2_out[3]),
        .Q(Q_OBUF[3]),
        .R(\Q[4]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \Q_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(p_2_out[4]),
        .Q(Q_OBUF[4]),
        .R(\Q[4]_i_1_n_0 ));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
