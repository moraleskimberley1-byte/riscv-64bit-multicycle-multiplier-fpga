// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Tue Nov 25 23:06:43 2025
// Host        : KIM running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/KIMOA/Desktop/FPGA_Proyectos/proyecto_arqui2/project_2/project_2.gen/sources_1/bd/design_1/ip/design_1_axis_fifo_in_0_0/design_1_axis_fifo_in_0_0_sim_netlist.v
// Design      : design_1_axis_fifo_in_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_axis_fifo_in_0_0,axis_fifo_in,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "axis_fifo_in,Vivado 2024.2" *) 
(* NotValidForBitStream *)
module design_1_axis_fifo_in_0_0
   (s00_axis_aclk,
    s00_axis_aresetn,
    s00_axis_tready,
    s00_axis_tdata,
    s00_axis_tstrb,
    s00_axis_tlast,
    s00_axis_tvalid,
    data_out,
    fifo_full,
    fifo_wr);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 s00_axis_aclk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s00_axis_aclk, ASSOCIATED_BUSIF s00_axis, ASSOCIATED_RESET s00_axis_aresetn, FREQ_HZ 99999001, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0" *) input s00_axis_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 s00_axis_aresetn RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s00_axis_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s00_axis_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s00_axis TREADY" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s00_axis, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0" *) output s00_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s00_axis TDATA" *) input [63:0]s00_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s00_axis TSTRB" *) input [7:0]s00_axis_tstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s00_axis TLAST" *) input s00_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s00_axis TVALID" *) input s00_axis_tvalid;
  output [64:0]data_out;
  input fifo_full;
  output fifo_wr;

  wire [64:0]data_out;
  wire fifo_full;
  wire fifo_wr;
  wire s00_axis_aclk;
  wire s00_axis_aresetn;
  wire [63:0]s00_axis_tdata;
  wire s00_axis_tlast;
  wire s00_axis_tready;
  wire s00_axis_tvalid;

  design_1_axis_fifo_in_0_0_axis_fifo_in inst
       (.D({s00_axis_tlast,s00_axis_tdata}),
        .data_out(data_out),
        .fifo_full(fifo_full),
        .fifo_wr(fifo_wr),
        .s00_axis_aclk(s00_axis_aclk),
        .s00_axis_aresetn(s00_axis_aresetn),
        .s00_axis_tvalid(s00_axis_tvalid));
  LUT1 #(
    .INIT(2'h1)) 
    s00_axis_tready_INST_0
       (.I0(fifo_full),
        .O(s00_axis_tready));
endmodule

(* ORIG_REF_NAME = "axis_fifo_in" *) 
module design_1_axis_fifo_in_0_0_axis_fifo_in
   (fifo_wr,
    data_out,
    s00_axis_aclk,
    fifo_full,
    s00_axis_tvalid,
    s00_axis_aresetn,
    D);
  output fifo_wr;
  output [64:0]data_out;
  input s00_axis_aclk;
  input fifo_full;
  input s00_axis_tvalid;
  input s00_axis_aresetn;
  input [64:0]D;

  wire [64:0]D;
  wire [64:0]data_out;
  wire \data_out_reg[64]_i_2_n_0 ;
  wire fifo_full;
  wire fifo_wr;
  wire fifo_wr_reg_i_1_n_0;
  wire p_0_in;
  wire s00_axis_aclk;
  wire s00_axis_aresetn;
  wire s00_axis_tvalid;

  LUT1 #(
    .INIT(2'h1)) 
    \data_out_reg[64]_i_1 
       (.I0(s00_axis_aresetn),
        .O(p_0_in));
  LUT2 #(
    .INIT(4'h2)) 
    \data_out_reg[64]_i_2 
       (.I0(s00_axis_tvalid),
        .I1(fifo_full),
        .O(\data_out_reg[64]_i_2_n_0 ));
  FDRE \data_out_reg_reg[0] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[0]),
        .Q(data_out[0]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[10] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[10]),
        .Q(data_out[10]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[11] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[11]),
        .Q(data_out[11]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[12] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[12]),
        .Q(data_out[12]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[13] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[13]),
        .Q(data_out[13]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[14] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[14]),
        .Q(data_out[14]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[15] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[15]),
        .Q(data_out[15]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[16] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[16]),
        .Q(data_out[16]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[17] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[17]),
        .Q(data_out[17]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[18] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[18]),
        .Q(data_out[18]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[19] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[19]),
        .Q(data_out[19]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[1] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[1]),
        .Q(data_out[1]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[20] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[20]),
        .Q(data_out[20]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[21] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[21]),
        .Q(data_out[21]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[22] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[22]),
        .Q(data_out[22]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[23] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[23]),
        .Q(data_out[23]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[24] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[24]),
        .Q(data_out[24]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[25] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[25]),
        .Q(data_out[25]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[26] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[26]),
        .Q(data_out[26]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[27] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[27]),
        .Q(data_out[27]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[28] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[28]),
        .Q(data_out[28]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[29] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[29]),
        .Q(data_out[29]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[2] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[2]),
        .Q(data_out[2]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[30] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[30]),
        .Q(data_out[30]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[31] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[31]),
        .Q(data_out[31]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[32] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[32]),
        .Q(data_out[32]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[33] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[33]),
        .Q(data_out[33]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[34] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[34]),
        .Q(data_out[34]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[35] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[35]),
        .Q(data_out[35]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[36] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[36]),
        .Q(data_out[36]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[37] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[37]),
        .Q(data_out[37]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[38] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[38]),
        .Q(data_out[38]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[39] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[39]),
        .Q(data_out[39]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[3] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[3]),
        .Q(data_out[3]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[40] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[40]),
        .Q(data_out[40]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[41] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[41]),
        .Q(data_out[41]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[42] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[42]),
        .Q(data_out[42]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[43] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[43]),
        .Q(data_out[43]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[44] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[44]),
        .Q(data_out[44]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[45] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[45]),
        .Q(data_out[45]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[46] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[46]),
        .Q(data_out[46]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[47] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[47]),
        .Q(data_out[47]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[48] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[48]),
        .Q(data_out[48]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[49] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[49]),
        .Q(data_out[49]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[4] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[4]),
        .Q(data_out[4]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[50] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[50]),
        .Q(data_out[50]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[51] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[51]),
        .Q(data_out[51]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[52] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[52]),
        .Q(data_out[52]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[53] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[53]),
        .Q(data_out[53]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[54] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[54]),
        .Q(data_out[54]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[55] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[55]),
        .Q(data_out[55]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[56] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[56]),
        .Q(data_out[56]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[57] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[57]),
        .Q(data_out[57]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[58] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[58]),
        .Q(data_out[58]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[59] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[59]),
        .Q(data_out[59]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[5] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[5]),
        .Q(data_out[5]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[60] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[60]),
        .Q(data_out[60]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[61] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[61]),
        .Q(data_out[61]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[62] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[62]),
        .Q(data_out[62]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[63] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[63]),
        .Q(data_out[63]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[64] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[64]),
        .Q(data_out[64]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[6] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[6]),
        .Q(data_out[6]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[7] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[7]),
        .Q(data_out[7]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[8] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[8]),
        .Q(data_out[8]),
        .R(p_0_in));
  FDRE \data_out_reg_reg[9] 
       (.C(s00_axis_aclk),
        .CE(\data_out_reg[64]_i_2_n_0 ),
        .D(D[9]),
        .Q(data_out[9]),
        .R(p_0_in));
  LUT3 #(
    .INIT(8'h40)) 
    fifo_wr_reg_i_1
       (.I0(fifo_full),
        .I1(s00_axis_tvalid),
        .I2(s00_axis_aresetn),
        .O(fifo_wr_reg_i_1_n_0));
  FDRE fifo_wr_reg_reg
       (.C(s00_axis_aclk),
        .CE(1'b1),
        .D(fifo_wr_reg_i_1_n_0),
        .Q(fifo_wr),
        .R(1'b0));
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
