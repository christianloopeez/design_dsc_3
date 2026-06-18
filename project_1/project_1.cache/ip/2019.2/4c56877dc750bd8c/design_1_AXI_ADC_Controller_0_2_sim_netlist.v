// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Tue Dec 16 22:14:18 2025
// Host        : LAPTOP-E5BAQ96U running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_AXI_ADC_Controller_0_2_sim_netlist.v
// Design      : design_1_AXI_ADC_Controller_0_2
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ADC_Controller
   (AR,
    CS_reg,
    sclk,
    D,
    s00_axi_aclk,
    s00_axi_aresetn,
    Q,
    sdata,
    axi_araddr);
  output [0:0]AR;
  output CS_reg;
  output sclk;
  output [31:0]D;
  input s00_axi_aclk;
  input s00_axi_aresetn;
  input [31:0]Q;
  input sdata;
  input [1:0]axi_araddr;

  wire [0:0]AR;
  wire CS_reg;
  wire [31:0]D;
  wire [11:0]DATA_OUT;
  wire FSM_ADC_n_1;
  wire FSM_ADC_n_2;
  wire FSM_ADC_n_3;
  wire FSM_ADC_n_5;
  wire FSM_ADC_n_6;
  wire [11:0]MAV_OUT;
  wire [31:0]Q;
  wire [1:0]axi_araddr;
  wire drdy_d1;
  wire drdy_d2;
  wire drdy_d3;
  wire drdy_d4;
  wire internal_start_reg_n_0;
  wire p_0_in;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire [11:0]s_DATA_LATCHED;
  wire \s_DATA_LATCHED[11]_i_1_n_0 ;
  wire s_reg;
  wire sample_tick;
  wire sclk;
  wire sdata;
  wire [1:0]state;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_FSM FSM_ADC
       (.CS_reg_0(CS_reg),
        .DRDY_reg_0(FSM_ADC_n_1),
        .DRDY_reg_1(AR),
        .E(FSM_ADC_n_3),
        .\FSM_sequential_state_reg[0]_0 (FSM_ADC_n_2),
        .\FSM_sequential_state_reg[0]_1 (internal_start_reg_n_0),
        .\FSM_sequential_state_reg[1]_0 (FSM_ADC_n_5),
        .\FSM_sequential_state_reg[1]_1 (FSM_ADC_n_6),
        .Q(Q[0]),
        .en_Shift_reg_0(s_reg),
        .p_0_in(p_0_in),
        .s00_axi_aclk(s00_axi_aclk),
        .sample_tick(sample_tick),
        .state(state));
  (* FSM_ENCODED_STATES = "s_acquiring:01,s_wait_clear:10,s_idle:00,iSTATE:11" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(AR),
        .D(FSM_ADC_n_6),
        .Q(state[0]));
  (* FSM_ENCODED_STATES = "s_acquiring:01,s_wait_clear:10,s_idle:00,iSTATE:11" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(AR),
        .D(FSM_ADC_n_5),
        .Q(state[1]));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_FrequencyMeter Inst_FreqMeter
       (.D(D),
        .MAV_OUT(MAV_OUT),
        .Q(s_DATA_LATCHED),
        .axi_araddr(axi_araddr),
        .\axi_rdata_reg[11] (DATA_OUT),
        .\axi_rdata_reg[31] (Q),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_aresetn_0(AR));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_MovingAverage Inst_MAV
       (.MAV_OUT(MAV_OUT),
        .Q(s_DATA_LATCHED),
        .drdy_d4(drdy_d4),
        .\r3_reg[0]_0 (AR),
        .s00_axi_aclk(s00_axi_aclk));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Prescaler PSC_ADC
       (.s00_axi_aclk(s00_axi_aclk),
        .sample_tick(sample_tick),
        .sample_tick_reg_0(AR),
        .sclk(sclk));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ShiftRegister ShiftReg_ADC
       (.E(s_reg),
        .Q(DATA_OUT),
        .\bit_count_reg[0]_0 (CS_reg),
        .\bit_count_reg[0]_1 (AR),
        .\bit_count_reg[4]_0 (FSM_ADC_n_3),
        .p_0_in(p_0_in),
        .s00_axi_aclk(s00_axi_aclk),
        .sdata(sdata));
  FDCE #(
    .INIT(1'b0)) 
    drdy_d1_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(AR),
        .D(FSM_ADC_n_1),
        .Q(drdy_d1));
  FDCE #(
    .INIT(1'b0)) 
    drdy_d2_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(AR),
        .D(drdy_d1),
        .Q(drdy_d2));
  FDCE #(
    .INIT(1'b0)) 
    drdy_d3_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(AR),
        .D(drdy_d2),
        .Q(drdy_d3));
  FDCE #(
    .INIT(1'b0)) 
    drdy_d4_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(AR),
        .D(drdy_d3),
        .Q(drdy_d4));
  FDCE #(
    .INIT(1'b0)) 
    internal_start_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(AR),
        .D(FSM_ADC_n_2),
        .Q(internal_start_reg_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    \s_DATA_LATCHED[11]_i_1 
       (.I0(s00_axi_aresetn),
        .I1(drdy_d3),
        .O(\s_DATA_LATCHED[11]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \s_DATA_LATCHED_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\s_DATA_LATCHED[11]_i_1_n_0 ),
        .D(DATA_OUT[0]),
        .Q(s_DATA_LATCHED[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \s_DATA_LATCHED_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\s_DATA_LATCHED[11]_i_1_n_0 ),
        .D(DATA_OUT[10]),
        .Q(s_DATA_LATCHED[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \s_DATA_LATCHED_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\s_DATA_LATCHED[11]_i_1_n_0 ),
        .D(DATA_OUT[11]),
        .Q(s_DATA_LATCHED[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \s_DATA_LATCHED_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\s_DATA_LATCHED[11]_i_1_n_0 ),
        .D(DATA_OUT[1]),
        .Q(s_DATA_LATCHED[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \s_DATA_LATCHED_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\s_DATA_LATCHED[11]_i_1_n_0 ),
        .D(DATA_OUT[2]),
        .Q(s_DATA_LATCHED[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \s_DATA_LATCHED_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\s_DATA_LATCHED[11]_i_1_n_0 ),
        .D(DATA_OUT[3]),
        .Q(s_DATA_LATCHED[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \s_DATA_LATCHED_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\s_DATA_LATCHED[11]_i_1_n_0 ),
        .D(DATA_OUT[4]),
        .Q(s_DATA_LATCHED[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \s_DATA_LATCHED_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\s_DATA_LATCHED[11]_i_1_n_0 ),
        .D(DATA_OUT[5]),
        .Q(s_DATA_LATCHED[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \s_DATA_LATCHED_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\s_DATA_LATCHED[11]_i_1_n_0 ),
        .D(DATA_OUT[6]),
        .Q(s_DATA_LATCHED[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \s_DATA_LATCHED_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\s_DATA_LATCHED[11]_i_1_n_0 ),
        .D(DATA_OUT[7]),
        .Q(s_DATA_LATCHED[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \s_DATA_LATCHED_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\s_DATA_LATCHED[11]_i_1_n_0 ),
        .D(DATA_OUT[8]),
        .Q(s_DATA_LATCHED[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \s_DATA_LATCHED_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\s_DATA_LATCHED[11]_i_1_n_0 ),
        .D(DATA_OUT[9]),
        .Q(s_DATA_LATCHED[9]),
        .R(1'b0));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0
   (cs_n,
    sclk,
    S_AXI_WREADY,
    S_AXI_AWREADY,
    S_AXI_ARREADY,
    s00_axi_rdata,
    s00_axi_rvalid,
    s00_axi_bvalid,
    s00_axi_aresetn,
    s00_axi_aclk,
    sdata,
    s00_axi_awaddr,
    s00_axi_wdata,
    s00_axi_araddr,
    s00_axi_arvalid,
    s00_axi_awvalid,
    s00_axi_wvalid,
    s00_axi_bready,
    s00_axi_rready);
  output cs_n;
  output sclk;
  output S_AXI_WREADY;
  output S_AXI_AWREADY;
  output S_AXI_ARREADY;
  output [31:0]s00_axi_rdata;
  output s00_axi_rvalid;
  output s00_axi_bvalid;
  input s00_axi_aresetn;
  input s00_axi_aclk;
  input sdata;
  input [1:0]s00_axi_awaddr;
  input [31:0]s00_axi_wdata;
  input [1:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input s00_axi_awvalid;
  input s00_axi_wvalid;
  input s00_axi_bready;
  input s00_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire cs_n;
  wire s00_axi_aclk;
  wire [1:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [1:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wvalid;
  wire sclk;
  wire sdata;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0_S00_AXI AXI_ADC_Controller_v1_0_S00_AXI_inst
       (.S_AXI_ARREADY(S_AXI_ARREADY),
        .S_AXI_AWREADY(S_AXI_AWREADY),
        .S_AXI_WREADY(S_AXI_WREADY),
        .cs_n(cs_n),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_rvalid(s00_axi_rvalid),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wvalid(s00_axi_wvalid),
        .sclk(sclk),
        .sdata(sdata));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0_S00_AXI
   (cs_n,
    sclk,
    S_AXI_WREADY,
    S_AXI_AWREADY,
    S_AXI_ARREADY,
    s00_axi_rdata,
    s00_axi_rvalid,
    s00_axi_bvalid,
    s00_axi_aresetn,
    s00_axi_aclk,
    sdata,
    s00_axi_awaddr,
    s00_axi_wdata,
    s00_axi_araddr,
    s00_axi_arvalid,
    s00_axi_awvalid,
    s00_axi_wvalid,
    s00_axi_bready,
    s00_axi_rready);
  output cs_n;
  output sclk;
  output S_AXI_WREADY;
  output S_AXI_AWREADY;
  output S_AXI_ARREADY;
  output [31:0]s00_axi_rdata;
  output s00_axi_rvalid;
  output s00_axi_bvalid;
  input s00_axi_aresetn;
  input s00_axi_aclk;
  input sdata;
  input [1:0]s00_axi_awaddr;
  input [31:0]s00_axi_wdata;
  input [1:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input s00_axi_awvalid;
  input s00_axi_wvalid;
  input s00_axi_bready;
  input s00_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire aw_en_i_1_n_0;
  wire aw_en_reg_n_0;
  wire [3:2]axi_araddr;
  wire \axi_araddr[2]_i_1_n_0 ;
  wire \axi_araddr[3]_i_1_n_0 ;
  wire axi_arready0;
  wire \axi_awaddr[2]_i_1_n_0 ;
  wire \axi_awaddr[3]_i_1_n_0 ;
  wire axi_awready0;
  wire axi_bvalid_i_1_n_0;
  wire axi_rdata;
  wire axi_rvalid_i_1_n_0;
  wire axi_wready0;
  wire cs_n;
  wire [31:0]p_0_in;
  wire [1:0]p_0_in_0;
  wire rst;
  wire s00_axi_aclk;
  wire [1:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [1:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wvalid;
  wire sclk;
  wire sdata;
  wire [31:1]slv_reg0;
  wire slv_reg0_1;
  wire \slv_reg0_reg_n_0_[0] ;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ADC_Controller Inst_ADC
       (.AR(rst),
        .CS_reg(cs_n),
        .D(p_0_in),
        .Q({slv_reg0,\slv_reg0_reg_n_0_[0] }),
        .axi_araddr(axi_araddr),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .sclk(sclk),
        .sdata(sdata));
  LUT6 #(
    .INIT(64'hF7FFF700F700F700)) 
    aw_en_i_1
       (.I0(s00_axi_wvalid),
        .I1(s00_axi_awvalid),
        .I2(S_AXI_AWREADY),
        .I3(aw_en_reg_n_0),
        .I4(s00_axi_bready),
        .I5(s00_axi_bvalid),
        .O(aw_en_i_1_n_0));
  FDSE aw_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(aw_en_i_1_n_0),
        .Q(aw_en_reg_n_0),
        .S(rst));
  LUT5 #(
    .INIT(32'hFBFF0800)) 
    \axi_araddr[2]_i_1 
       (.I0(s00_axi_araddr[0]),
        .I1(s00_axi_aresetn),
        .I2(S_AXI_ARREADY),
        .I3(s00_axi_arvalid),
        .I4(axi_araddr[2]),
        .O(\axi_araddr[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFBFF0800)) 
    \axi_araddr[3]_i_1 
       (.I0(s00_axi_araddr[1]),
        .I1(s00_axi_aresetn),
        .I2(S_AXI_ARREADY),
        .I3(s00_axi_arvalid),
        .I4(axi_araddr[3]),
        .O(\axi_araddr[3]_i_1_n_0 ));
  FDRE \axi_araddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[2]_i_1_n_0 ),
        .Q(axi_araddr[2]),
        .R(1'b0));
  FDRE \axi_araddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[3]_i_1_n_0 ),
        .Q(axi_araddr[3]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'h2)) 
    axi_arready_i_1
       (.I0(s00_axi_arvalid),
        .I1(S_AXI_ARREADY),
        .O(axi_arready0));
  FDRE axi_arready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_arready0),
        .Q(S_AXI_ARREADY),
        .R(rst));
  LUT4 #(
    .INIT(16'hBF80)) 
    \axi_awaddr[2]_i_1 
       (.I0(s00_axi_awaddr[0]),
        .I1(s00_axi_aresetn),
        .I2(axi_awready0),
        .I3(p_0_in_0[0]),
        .O(\axi_awaddr[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \axi_awaddr[3]_i_1 
       (.I0(s00_axi_awaddr[1]),
        .I1(s00_axi_aresetn),
        .I2(axi_awready0),
        .I3(p_0_in_0[1]),
        .O(\axi_awaddr[3]_i_1_n_0 ));
  FDRE \axi_awaddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[2]_i_1_n_0 ),
        .Q(p_0_in_0[0]),
        .R(1'b0));
  FDRE \axi_awaddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[3]_i_1_n_0 ),
        .Q(p_0_in_0[1]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    axi_awready_i_1
       (.I0(aw_en_reg_n_0),
        .I1(S_AXI_AWREADY),
        .I2(s00_axi_awvalid),
        .I3(s00_axi_wvalid),
        .O(axi_awready0));
  FDRE axi_awready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_awready0),
        .Q(S_AXI_AWREADY),
        .R(rst));
  LUT6 #(
    .INIT(64'h0000FFFF80008000)) 
    axi_bvalid_i_1
       (.I0(S_AXI_AWREADY),
        .I1(S_AXI_WREADY),
        .I2(s00_axi_wvalid),
        .I3(s00_axi_awvalid),
        .I4(s00_axi_bready),
        .I5(s00_axi_bvalid),
        .O(axi_bvalid_i_1_n_0));
  FDRE axi_bvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(s00_axi_bvalid),
        .R(rst));
  LUT4 #(
    .INIT(16'h0800)) 
    \axi_rdata[31]_i_1 
       (.I0(s00_axi_aresetn),
        .I1(S_AXI_ARREADY),
        .I2(s00_axi_rvalid),
        .I3(s00_axi_arvalid),
        .O(axi_rdata));
  FDRE \axi_rdata_reg[0] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[0]),
        .Q(s00_axi_rdata[0]),
        .R(1'b0));
  FDRE \axi_rdata_reg[10] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[10]),
        .Q(s00_axi_rdata[10]),
        .R(1'b0));
  FDRE \axi_rdata_reg[11] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[11]),
        .Q(s00_axi_rdata[11]),
        .R(1'b0));
  FDRE \axi_rdata_reg[12] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[12]),
        .Q(s00_axi_rdata[12]),
        .R(1'b0));
  FDRE \axi_rdata_reg[13] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[13]),
        .Q(s00_axi_rdata[13]),
        .R(1'b0));
  FDRE \axi_rdata_reg[14] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[14]),
        .Q(s00_axi_rdata[14]),
        .R(1'b0));
  FDRE \axi_rdata_reg[15] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[15]),
        .Q(s00_axi_rdata[15]),
        .R(1'b0));
  FDRE \axi_rdata_reg[16] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[16]),
        .Q(s00_axi_rdata[16]),
        .R(1'b0));
  FDRE \axi_rdata_reg[17] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[17]),
        .Q(s00_axi_rdata[17]),
        .R(1'b0));
  FDRE \axi_rdata_reg[18] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[18]),
        .Q(s00_axi_rdata[18]),
        .R(1'b0));
  FDRE \axi_rdata_reg[19] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[19]),
        .Q(s00_axi_rdata[19]),
        .R(1'b0));
  FDRE \axi_rdata_reg[1] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[1]),
        .Q(s00_axi_rdata[1]),
        .R(1'b0));
  FDRE \axi_rdata_reg[20] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[20]),
        .Q(s00_axi_rdata[20]),
        .R(1'b0));
  FDRE \axi_rdata_reg[21] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[21]),
        .Q(s00_axi_rdata[21]),
        .R(1'b0));
  FDRE \axi_rdata_reg[22] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[22]),
        .Q(s00_axi_rdata[22]),
        .R(1'b0));
  FDRE \axi_rdata_reg[23] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[23]),
        .Q(s00_axi_rdata[23]),
        .R(1'b0));
  FDRE \axi_rdata_reg[24] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[24]),
        .Q(s00_axi_rdata[24]),
        .R(1'b0));
  FDRE \axi_rdata_reg[25] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[25]),
        .Q(s00_axi_rdata[25]),
        .R(1'b0));
  FDRE \axi_rdata_reg[26] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[26]),
        .Q(s00_axi_rdata[26]),
        .R(1'b0));
  FDRE \axi_rdata_reg[27] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[27]),
        .Q(s00_axi_rdata[27]),
        .R(1'b0));
  FDRE \axi_rdata_reg[28] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[28]),
        .Q(s00_axi_rdata[28]),
        .R(1'b0));
  FDRE \axi_rdata_reg[29] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[29]),
        .Q(s00_axi_rdata[29]),
        .R(1'b0));
  FDRE \axi_rdata_reg[2] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[2]),
        .Q(s00_axi_rdata[2]),
        .R(1'b0));
  FDRE \axi_rdata_reg[30] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[30]),
        .Q(s00_axi_rdata[30]),
        .R(1'b0));
  FDRE \axi_rdata_reg[31] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[31]),
        .Q(s00_axi_rdata[31]),
        .R(1'b0));
  FDRE \axi_rdata_reg[3] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[3]),
        .Q(s00_axi_rdata[3]),
        .R(1'b0));
  FDRE \axi_rdata_reg[4] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[4]),
        .Q(s00_axi_rdata[4]),
        .R(1'b0));
  FDRE \axi_rdata_reg[5] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[5]),
        .Q(s00_axi_rdata[5]),
        .R(1'b0));
  FDRE \axi_rdata_reg[6] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[6]),
        .Q(s00_axi_rdata[6]),
        .R(1'b0));
  FDRE \axi_rdata_reg[7] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[7]),
        .Q(s00_axi_rdata[7]),
        .R(1'b0));
  FDRE \axi_rdata_reg[8] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[8]),
        .Q(s00_axi_rdata[8]),
        .R(1'b0));
  FDRE \axi_rdata_reg[9] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(p_0_in[9]),
        .Q(s00_axi_rdata[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT4 #(
    .INIT(16'h08F8)) 
    axi_rvalid_i_1
       (.I0(S_AXI_ARREADY),
        .I1(s00_axi_arvalid),
        .I2(s00_axi_rvalid),
        .I3(s00_axi_rready),
        .O(axi_rvalid_i_1_n_0));
  FDRE axi_rvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(s00_axi_rvalid),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    axi_wready_i_1
       (.I0(aw_en_reg_n_0),
        .I1(S_AXI_WREADY),
        .I2(s00_axi_awvalid),
        .I3(s00_axi_wvalid),
        .O(axi_wready0));
  FDRE axi_wready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_wready0),
        .Q(S_AXI_WREADY),
        .R(rst));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \slv_reg0[31]_i_1 
       (.I0(S_AXI_WREADY),
        .I1(S_AXI_AWREADY),
        .I2(s00_axi_wvalid),
        .I3(p_0_in_0[1]),
        .I4(p_0_in_0[0]),
        .I5(s00_axi_awvalid),
        .O(slv_reg0_1));
  FDRE \slv_reg0_reg[0] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[0]),
        .Q(\slv_reg0_reg_n_0_[0] ),
        .R(rst));
  FDRE \slv_reg0_reg[10] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[10]),
        .Q(slv_reg0[10]),
        .R(rst));
  FDRE \slv_reg0_reg[11] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[11]),
        .Q(slv_reg0[11]),
        .R(rst));
  FDRE \slv_reg0_reg[12] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[12]),
        .Q(slv_reg0[12]),
        .R(rst));
  FDRE \slv_reg0_reg[13] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[13]),
        .Q(slv_reg0[13]),
        .R(rst));
  FDRE \slv_reg0_reg[14] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[14]),
        .Q(slv_reg0[14]),
        .R(rst));
  FDRE \slv_reg0_reg[15] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[15]),
        .Q(slv_reg0[15]),
        .R(rst));
  FDRE \slv_reg0_reg[16] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[16]),
        .Q(slv_reg0[16]),
        .R(rst));
  FDRE \slv_reg0_reg[17] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[17]),
        .Q(slv_reg0[17]),
        .R(rst));
  FDRE \slv_reg0_reg[18] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[18]),
        .Q(slv_reg0[18]),
        .R(rst));
  FDRE \slv_reg0_reg[19] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[19]),
        .Q(slv_reg0[19]),
        .R(rst));
  FDRE \slv_reg0_reg[1] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[1]),
        .Q(slv_reg0[1]),
        .R(rst));
  FDRE \slv_reg0_reg[20] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[20]),
        .Q(slv_reg0[20]),
        .R(rst));
  FDRE \slv_reg0_reg[21] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[21]),
        .Q(slv_reg0[21]),
        .R(rst));
  FDRE \slv_reg0_reg[22] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[22]),
        .Q(slv_reg0[22]),
        .R(rst));
  FDRE \slv_reg0_reg[23] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[23]),
        .Q(slv_reg0[23]),
        .R(rst));
  FDRE \slv_reg0_reg[24] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[24]),
        .Q(slv_reg0[24]),
        .R(rst));
  FDRE \slv_reg0_reg[25] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[25]),
        .Q(slv_reg0[25]),
        .R(rst));
  FDRE \slv_reg0_reg[26] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[26]),
        .Q(slv_reg0[26]),
        .R(rst));
  FDRE \slv_reg0_reg[27] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[27]),
        .Q(slv_reg0[27]),
        .R(rst));
  FDRE \slv_reg0_reg[28] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[28]),
        .Q(slv_reg0[28]),
        .R(rst));
  FDRE \slv_reg0_reg[29] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[29]),
        .Q(slv_reg0[29]),
        .R(rst));
  FDRE \slv_reg0_reg[2] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[2]),
        .Q(slv_reg0[2]),
        .R(rst));
  FDRE \slv_reg0_reg[30] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[30]),
        .Q(slv_reg0[30]),
        .R(rst));
  FDRE \slv_reg0_reg[31] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[31]),
        .Q(slv_reg0[31]),
        .R(rst));
  FDRE \slv_reg0_reg[3] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[3]),
        .Q(slv_reg0[3]),
        .R(rst));
  FDRE \slv_reg0_reg[4] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[4]),
        .Q(slv_reg0[4]),
        .R(rst));
  FDRE \slv_reg0_reg[5] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[5]),
        .Q(slv_reg0[5]),
        .R(rst));
  FDRE \slv_reg0_reg[6] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[6]),
        .Q(slv_reg0[6]),
        .R(rst));
  FDRE \slv_reg0_reg[7] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[7]),
        .Q(slv_reg0[7]),
        .R(rst));
  FDRE \slv_reg0_reg[8] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[8]),
        .Q(slv_reg0[8]),
        .R(rst));
  FDRE \slv_reg0_reg[9] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_1),
        .D(s00_axi_wdata[9]),
        .Q(slv_reg0[9]),
        .R(rst));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_FSM
   (CS_reg_0,
    DRDY_reg_0,
    \FSM_sequential_state_reg[0]_0 ,
    E,
    en_Shift_reg_0,
    \FSM_sequential_state_reg[1]_0 ,
    \FSM_sequential_state_reg[1]_1 ,
    s00_axi_aclk,
    DRDY_reg_1,
    state,
    sample_tick,
    Q,
    p_0_in,
    \FSM_sequential_state_reg[0]_1 );
  output CS_reg_0;
  output DRDY_reg_0;
  output \FSM_sequential_state_reg[0]_0 ;
  output [0:0]E;
  output [0:0]en_Shift_reg_0;
  output \FSM_sequential_state_reg[1]_0 ;
  output \FSM_sequential_state_reg[1]_1 ;
  input s00_axi_aclk;
  input DRDY_reg_1;
  input [1:0]state;
  input sample_tick;
  input [0:0]Q;
  input p_0_in;
  input \FSM_sequential_state_reg[0]_1 ;

  wire CS_i_1_n_0;
  wire CS_reg_0;
  wire DRDY_i_1_n_0;
  wire DRDY_reg_0;
  wire DRDY_reg_1;
  wire [0:0]E;
  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state_reg[0]_0 ;
  wire \FSM_sequential_state_reg[0]_1 ;
  wire \FSM_sequential_state_reg[1]_0 ;
  wire \FSM_sequential_state_reg[1]_1 ;
  wire [0:0]Q;
  wire en_Shift;
  wire en_Shift_i_1_n_0;
  wire [0:0]en_Shift_reg_0;
  wire p_0_in;
  wire s00_axi_aclk;
  wire sample_tick;
  wire [1:0]state;
  wire [1:0]state__0;

  LUT2 #(
    .INIT(4'h9)) 
    CS_i_1
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .O(CS_i_1_n_0));
  FDPE CS_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(CS_i_1_n_0),
        .PRE(DRDY_reg_1),
        .Q(CS_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h8)) 
    DRDY_i_1
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .O(DRDY_i_1_n_0));
  FDCE DRDY_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(DRDY_reg_1),
        .D(DRDY_i_1_n_0),
        .Q(DRDY_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00B83330)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(p_0_in),
        .I1(state__0[1]),
        .I2(\FSM_sequential_state_reg[0]_1 ),
        .I3(state__0[0]),
        .I4(sample_tick),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hB510)) 
    \FSM_sequential_state[0]_i_1__0 
       (.I0(state[1]),
        .I1(DRDY_reg_0),
        .I2(state[0]),
        .I3(Q),
        .O(\FSM_sequential_state_reg[1]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h62)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(state__0[1]),
        .I1(state__0[0]),
        .I2(sample_tick),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hEA40)) 
    \FSM_sequential_state[1]_i_1__0 
       (.I0(state[1]),
        .I1(DRDY_reg_0),
        .I2(state[0]),
        .I3(Q),
        .O(\FSM_sequential_state_reg[1]_0 ));
  (* FSM_ENCODED_STATES = "start_conv:01,shifting:10,idle:00,done:11" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(DRDY_reg_1),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state__0[0]));
  (* FSM_ENCODED_STATES = "start_conv:01,shifting:10,idle:00,done:11" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(DRDY_reg_1),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(state__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \bit_count[4]_i_1 
       (.I0(CS_reg_0),
        .I1(en_Shift),
        .O(E));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h40)) 
    en_Shift_i_1
       (.I0(state__0[0]),
        .I1(sample_tick),
        .I2(state__0[1]),
        .O(en_Shift_i_1_n_0));
  FDCE en_Shift_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(DRDY_reg_1),
        .D(en_Shift_i_1_n_0),
        .Q(en_Shift));
  LUT2 #(
    .INIT(4'h2)) 
    internal_start_i_1
       (.I0(state[0]),
        .I1(DRDY_reg_0),
        .O(\FSM_sequential_state_reg[0]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \s_reg[13]_i_1 
       (.I0(en_Shift),
        .I1(CS_reg_0),
        .O(en_Shift_reg_0));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_FrequencyMeter
   (s00_axi_aresetn_0,
    D,
    Q,
    s00_axi_aresetn,
    \axi_rdata_reg[11] ,
    axi_araddr,
    MAV_OUT,
    \axi_rdata_reg[31] ,
    s00_axi_aclk);
  output s00_axi_aresetn_0;
  output [31:0]D;
  input [11:0]Q;
  input s00_axi_aresetn;
  input [11:0]\axi_rdata_reg[11] ;
  input [1:0]axi_araddr;
  input [11:0]MAV_OUT;
  input [31:0]\axi_rdata_reg[31] ;
  input s00_axi_aclk;

  wire [31:0]D;
  wire [11:0]MAV_OUT;
  wire [31:0]PERIOD_OUT;
  wire [11:0]Q;
  wire [1:0]axi_araddr;
  wire [11:0]\axi_rdata_reg[11] ;
  wire [31:0]\axi_rdata_reg[31] ;
  wire current_freq;
  wire [27:1]data0;
  wire pulse_count;
  wire pulse_count0_carry__0_n_0;
  wire pulse_count0_carry__0_n_1;
  wire pulse_count0_carry__0_n_2;
  wire pulse_count0_carry__0_n_3;
  wire pulse_count0_carry__0_n_4;
  wire pulse_count0_carry__0_n_5;
  wire pulse_count0_carry__0_n_6;
  wire pulse_count0_carry__0_n_7;
  wire pulse_count0_carry__1_n_0;
  wire pulse_count0_carry__1_n_1;
  wire pulse_count0_carry__1_n_2;
  wire pulse_count0_carry__1_n_3;
  wire pulse_count0_carry__1_n_4;
  wire pulse_count0_carry__1_n_5;
  wire pulse_count0_carry__1_n_6;
  wire pulse_count0_carry__1_n_7;
  wire pulse_count0_carry__2_n_0;
  wire pulse_count0_carry__2_n_1;
  wire pulse_count0_carry__2_n_2;
  wire pulse_count0_carry__2_n_3;
  wire pulse_count0_carry__2_n_4;
  wire pulse_count0_carry__2_n_5;
  wire pulse_count0_carry__2_n_6;
  wire pulse_count0_carry__2_n_7;
  wire pulse_count0_carry__3_n_0;
  wire pulse_count0_carry__3_n_1;
  wire pulse_count0_carry__3_n_2;
  wire pulse_count0_carry__3_n_3;
  wire pulse_count0_carry__3_n_4;
  wire pulse_count0_carry__3_n_5;
  wire pulse_count0_carry__3_n_6;
  wire pulse_count0_carry__3_n_7;
  wire pulse_count0_carry__4_n_0;
  wire pulse_count0_carry__4_n_1;
  wire pulse_count0_carry__4_n_2;
  wire pulse_count0_carry__4_n_3;
  wire pulse_count0_carry__4_n_4;
  wire pulse_count0_carry__4_n_5;
  wire pulse_count0_carry__4_n_6;
  wire pulse_count0_carry__4_n_7;
  wire pulse_count0_carry__5_n_0;
  wire pulse_count0_carry__5_n_1;
  wire pulse_count0_carry__5_n_2;
  wire pulse_count0_carry__5_n_3;
  wire pulse_count0_carry__5_n_4;
  wire pulse_count0_carry__5_n_5;
  wire pulse_count0_carry__5_n_6;
  wire pulse_count0_carry__5_n_7;
  wire pulse_count0_carry__6_n_2;
  wire pulse_count0_carry__6_n_3;
  wire pulse_count0_carry__6_n_5;
  wire pulse_count0_carry__6_n_6;
  wire pulse_count0_carry__6_n_7;
  wire pulse_count0_carry_n_0;
  wire pulse_count0_carry_n_1;
  wire pulse_count0_carry_n_2;
  wire pulse_count0_carry_n_3;
  wire pulse_count0_carry_n_4;
  wire pulse_count0_carry_n_5;
  wire pulse_count0_carry_n_6;
  wire pulse_count0_carry_n_7;
  wire \pulse_count[0]_i_1_n_0 ;
  wire \pulse_count[10]_i_1_n_0 ;
  wire \pulse_count[11]_i_1_n_0 ;
  wire \pulse_count[12]_i_1_n_0 ;
  wire \pulse_count[13]_i_1_n_0 ;
  wire \pulse_count[14]_i_1_n_0 ;
  wire \pulse_count[15]_i_1_n_0 ;
  wire \pulse_count[16]_i_1_n_0 ;
  wire \pulse_count[17]_i_1_n_0 ;
  wire \pulse_count[18]_i_1_n_0 ;
  wire \pulse_count[19]_i_1_n_0 ;
  wire \pulse_count[1]_i_1_n_0 ;
  wire \pulse_count[20]_i_1_n_0 ;
  wire \pulse_count[21]_i_1_n_0 ;
  wire \pulse_count[22]_i_1_n_0 ;
  wire \pulse_count[23]_i_1_n_0 ;
  wire \pulse_count[24]_i_1_n_0 ;
  wire \pulse_count[25]_i_1_n_0 ;
  wire \pulse_count[26]_i_1_n_0 ;
  wire \pulse_count[27]_i_1_n_0 ;
  wire \pulse_count[28]_i_1_n_0 ;
  wire \pulse_count[29]_i_1_n_0 ;
  wire \pulse_count[2]_i_1_n_0 ;
  wire \pulse_count[30]_i_1_n_0 ;
  wire \pulse_count[31]_i_2_n_0 ;
  wire \pulse_count[3]_i_1_n_0 ;
  wire \pulse_count[4]_i_1_n_0 ;
  wire \pulse_count[5]_i_1_n_0 ;
  wire \pulse_count[6]_i_1_n_0 ;
  wire \pulse_count[7]_i_1_n_0 ;
  wire \pulse_count[8]_i_1_n_0 ;
  wire \pulse_count[9]_i_1_n_0 ;
  wire \pulse_count_reg_n_0_[0] ;
  wire \pulse_count_reg_n_0_[10] ;
  wire \pulse_count_reg_n_0_[11] ;
  wire \pulse_count_reg_n_0_[12] ;
  wire \pulse_count_reg_n_0_[13] ;
  wire \pulse_count_reg_n_0_[14] ;
  wire \pulse_count_reg_n_0_[15] ;
  wire \pulse_count_reg_n_0_[16] ;
  wire \pulse_count_reg_n_0_[17] ;
  wire \pulse_count_reg_n_0_[18] ;
  wire \pulse_count_reg_n_0_[19] ;
  wire \pulse_count_reg_n_0_[1] ;
  wire \pulse_count_reg_n_0_[20] ;
  wire \pulse_count_reg_n_0_[21] ;
  wire \pulse_count_reg_n_0_[22] ;
  wire \pulse_count_reg_n_0_[23] ;
  wire \pulse_count_reg_n_0_[24] ;
  wire \pulse_count_reg_n_0_[25] ;
  wire \pulse_count_reg_n_0_[26] ;
  wire \pulse_count_reg_n_0_[27] ;
  wire \pulse_count_reg_n_0_[28] ;
  wire \pulse_count_reg_n_0_[29] ;
  wire \pulse_count_reg_n_0_[2] ;
  wire \pulse_count_reg_n_0_[30] ;
  wire \pulse_count_reg_n_0_[31] ;
  wire \pulse_count_reg_n_0_[3] ;
  wire \pulse_count_reg_n_0_[4] ;
  wire \pulse_count_reg_n_0_[5] ;
  wire \pulse_count_reg_n_0_[6] ;
  wire \pulse_count_reg_n_0_[7] ;
  wire \pulse_count_reg_n_0_[8] ;
  wire \pulse_count_reg_n_0_[9] ;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire s00_axi_aresetn_0;
  wire signal_state0__5_carry__0_i_1_n_0;
  wire signal_state0__5_carry__0_i_2_n_0;
  wire signal_state0__5_carry__0_n_3;
  wire signal_state0__5_carry_i_1_n_0;
  wire signal_state0__5_carry_i_2_n_0;
  wire signal_state0__5_carry_i_3_n_0;
  wire signal_state0__5_carry_i_4_n_0;
  wire signal_state0__5_carry_i_5_n_0;
  wire signal_state0__5_carry_i_6_n_0;
  wire signal_state0__5_carry_i_7_n_0;
  wire signal_state0__5_carry_i_8_n_0;
  wire signal_state0__5_carry_n_0;
  wire signal_state0__5_carry_n_1;
  wire signal_state0__5_carry_n_2;
  wire signal_state0__5_carry_n_3;
  wire signal_state0_carry__0_i_1_n_0;
  wire signal_state0_carry__0_i_2_n_0;
  wire signal_state0_carry__0_i_3_n_0;
  wire signal_state0_carry__0_i_4_n_0;
  wire signal_state0_carry__0_n_2;
  wire signal_state0_carry__0_n_3;
  wire signal_state0_carry_i_1_n_0;
  wire signal_state0_carry_i_2_n_0;
  wire signal_state0_carry_i_3_n_0;
  wire signal_state0_carry_i_4_n_0;
  wire signal_state0_carry_i_5_n_0;
  wire signal_state0_carry_i_6_n_0;
  wire signal_state0_carry_i_7_n_0;
  wire signal_state0_carry_n_0;
  wire signal_state0_carry_n_1;
  wire signal_state0_carry_n_2;
  wire signal_state0_carry_n_3;
  wire signal_state_i_1_n_0;
  wire signal_state_reg_n_0;
  wire [27:0]timer_1s;
  wire timer_1s0_carry__0_n_0;
  wire timer_1s0_carry__0_n_1;
  wire timer_1s0_carry__0_n_2;
  wire timer_1s0_carry__0_n_3;
  wire timer_1s0_carry__1_n_0;
  wire timer_1s0_carry__1_n_1;
  wire timer_1s0_carry__1_n_2;
  wire timer_1s0_carry__1_n_3;
  wire timer_1s0_carry__2_n_0;
  wire timer_1s0_carry__2_n_1;
  wire timer_1s0_carry__2_n_2;
  wire timer_1s0_carry__2_n_3;
  wire timer_1s0_carry__3_n_0;
  wire timer_1s0_carry__3_n_1;
  wire timer_1s0_carry__3_n_2;
  wire timer_1s0_carry__3_n_3;
  wire timer_1s0_carry__4_n_0;
  wire timer_1s0_carry__4_n_1;
  wire timer_1s0_carry__4_n_2;
  wire timer_1s0_carry__4_n_3;
  wire timer_1s0_carry__5_n_2;
  wire timer_1s0_carry__5_n_3;
  wire timer_1s0_carry_n_0;
  wire timer_1s0_carry_n_1;
  wire timer_1s0_carry_n_2;
  wire timer_1s0_carry_n_3;
  wire \timer_1s[27]_i_2_n_0 ;
  wire \timer_1s[27]_i_3_n_0 ;
  wire \timer_1s[27]_i_4_n_0 ;
  wire \timer_1s[27]_i_5_n_0 ;
  wire \timer_1s[27]_i_6_n_0 ;
  wire \timer_1s[27]_i_7_n_0 ;
  wire \timer_1s[27]_i_8_n_0 ;
  wire \timer_1s_reg_n_0_[0] ;
  wire \timer_1s_reg_n_0_[10] ;
  wire \timer_1s_reg_n_0_[11] ;
  wire \timer_1s_reg_n_0_[12] ;
  wire \timer_1s_reg_n_0_[13] ;
  wire \timer_1s_reg_n_0_[14] ;
  wire \timer_1s_reg_n_0_[15] ;
  wire \timer_1s_reg_n_0_[16] ;
  wire \timer_1s_reg_n_0_[17] ;
  wire \timer_1s_reg_n_0_[18] ;
  wire \timer_1s_reg_n_0_[19] ;
  wire \timer_1s_reg_n_0_[1] ;
  wire \timer_1s_reg_n_0_[20] ;
  wire \timer_1s_reg_n_0_[21] ;
  wire \timer_1s_reg_n_0_[22] ;
  wire \timer_1s_reg_n_0_[23] ;
  wire \timer_1s_reg_n_0_[24] ;
  wire \timer_1s_reg_n_0_[25] ;
  wire \timer_1s_reg_n_0_[26] ;
  wire \timer_1s_reg_n_0_[27] ;
  wire \timer_1s_reg_n_0_[2] ;
  wire \timer_1s_reg_n_0_[3] ;
  wire \timer_1s_reg_n_0_[4] ;
  wire \timer_1s_reg_n_0_[5] ;
  wire \timer_1s_reg_n_0_[6] ;
  wire \timer_1s_reg_n_0_[7] ;
  wire \timer_1s_reg_n_0_[8] ;
  wire \timer_1s_reg_n_0_[9] ;
  wire [3:2]NLW_pulse_count0_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_pulse_count0_carry__6_O_UNCONNECTED;
  wire [3:0]NLW_signal_state0__5_carry_O_UNCONNECTED;
  wire [3:1]NLW_signal_state0__5_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_signal_state0__5_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_signal_state0_carry_O_UNCONNECTED;
  wire [3:2]NLW_signal_state0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_signal_state0_carry__0_O_UNCONNECTED;
  wire [3:2]NLW_timer_1s0_carry__5_CO_UNCONNECTED;
  wire [3:3]NLW_timer_1s0_carry__5_O_UNCONNECTED;

  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[0]_i_1 
       (.I0(PERIOD_OUT[0]),
        .I1(\axi_rdata_reg[11] [0]),
        .I2(axi_araddr[0]),
        .I3(MAV_OUT[0]),
        .I4(axi_araddr[1]),
        .I5(\axi_rdata_reg[31] [0]),
        .O(D[0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[10]_i_1 
       (.I0(PERIOD_OUT[10]),
        .I1(\axi_rdata_reg[11] [10]),
        .I2(axi_araddr[0]),
        .I3(MAV_OUT[10]),
        .I4(axi_araddr[1]),
        .I5(\axi_rdata_reg[31] [10]),
        .O(D[10]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[11]_i_1 
       (.I0(PERIOD_OUT[11]),
        .I1(\axi_rdata_reg[11] [11]),
        .I2(axi_araddr[0]),
        .I3(MAV_OUT[11]),
        .I4(axi_araddr[1]),
        .I5(\axi_rdata_reg[31] [11]),
        .O(D[11]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[12]_i_1 
       (.I0(PERIOD_OUT[12]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [12]),
        .I3(axi_araddr[1]),
        .O(D[12]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[13]_i_1 
       (.I0(PERIOD_OUT[13]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [13]),
        .I3(axi_araddr[1]),
        .O(D[13]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[14]_i_1 
       (.I0(PERIOD_OUT[14]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [14]),
        .I3(axi_araddr[1]),
        .O(D[14]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[15]_i_1 
       (.I0(PERIOD_OUT[15]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [15]),
        .I3(axi_araddr[1]),
        .O(D[15]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[16]_i_1 
       (.I0(PERIOD_OUT[16]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [16]),
        .I3(axi_araddr[1]),
        .O(D[16]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[17]_i_1 
       (.I0(PERIOD_OUT[17]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [17]),
        .I3(axi_araddr[1]),
        .O(D[17]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[18]_i_1 
       (.I0(PERIOD_OUT[18]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [18]),
        .I3(axi_araddr[1]),
        .O(D[18]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[19]_i_1 
       (.I0(PERIOD_OUT[19]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [19]),
        .I3(axi_araddr[1]),
        .O(D[19]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[1]_i_1 
       (.I0(PERIOD_OUT[1]),
        .I1(\axi_rdata_reg[11] [1]),
        .I2(axi_araddr[0]),
        .I3(MAV_OUT[1]),
        .I4(axi_araddr[1]),
        .I5(\axi_rdata_reg[31] [1]),
        .O(D[1]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[20]_i_1 
       (.I0(PERIOD_OUT[20]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [20]),
        .I3(axi_araddr[1]),
        .O(D[20]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[21]_i_1 
       (.I0(PERIOD_OUT[21]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [21]),
        .I3(axi_araddr[1]),
        .O(D[21]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[22]_i_1 
       (.I0(PERIOD_OUT[22]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [22]),
        .I3(axi_araddr[1]),
        .O(D[22]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[23]_i_1 
       (.I0(PERIOD_OUT[23]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [23]),
        .I3(axi_araddr[1]),
        .O(D[23]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[24]_i_1 
       (.I0(PERIOD_OUT[24]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [24]),
        .I3(axi_araddr[1]),
        .O(D[24]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[25]_i_1 
       (.I0(PERIOD_OUT[25]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [25]),
        .I3(axi_araddr[1]),
        .O(D[25]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[26]_i_1 
       (.I0(PERIOD_OUT[26]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [26]),
        .I3(axi_araddr[1]),
        .O(D[26]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[27]_i_1 
       (.I0(PERIOD_OUT[27]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [27]),
        .I3(axi_araddr[1]),
        .O(D[27]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[28]_i_1 
       (.I0(PERIOD_OUT[28]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [28]),
        .I3(axi_araddr[1]),
        .O(D[28]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[29]_i_1 
       (.I0(PERIOD_OUT[29]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [29]),
        .I3(axi_araddr[1]),
        .O(D[29]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[2]_i_1 
       (.I0(PERIOD_OUT[2]),
        .I1(\axi_rdata_reg[11] [2]),
        .I2(axi_araddr[0]),
        .I3(MAV_OUT[2]),
        .I4(axi_araddr[1]),
        .I5(\axi_rdata_reg[31] [2]),
        .O(D[2]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[30]_i_1 
       (.I0(PERIOD_OUT[30]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [30]),
        .I3(axi_araddr[1]),
        .O(D[30]));
  LUT4 #(
    .INIT(16'h8830)) 
    \axi_rdata[31]_i_2 
       (.I0(PERIOD_OUT[31]),
        .I1(axi_araddr[0]),
        .I2(\axi_rdata_reg[31] [31]),
        .I3(axi_araddr[1]),
        .O(D[31]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[3]_i_1 
       (.I0(PERIOD_OUT[3]),
        .I1(\axi_rdata_reg[11] [3]),
        .I2(axi_araddr[0]),
        .I3(MAV_OUT[3]),
        .I4(axi_araddr[1]),
        .I5(\axi_rdata_reg[31] [3]),
        .O(D[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[4]_i_1 
       (.I0(PERIOD_OUT[4]),
        .I1(\axi_rdata_reg[11] [4]),
        .I2(axi_araddr[0]),
        .I3(MAV_OUT[4]),
        .I4(axi_araddr[1]),
        .I5(\axi_rdata_reg[31] [4]),
        .O(D[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[5]_i_1 
       (.I0(PERIOD_OUT[5]),
        .I1(\axi_rdata_reg[11] [5]),
        .I2(axi_araddr[0]),
        .I3(MAV_OUT[5]),
        .I4(axi_araddr[1]),
        .I5(\axi_rdata_reg[31] [5]),
        .O(D[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[6]_i_1 
       (.I0(PERIOD_OUT[6]),
        .I1(\axi_rdata_reg[11] [6]),
        .I2(axi_araddr[0]),
        .I3(MAV_OUT[6]),
        .I4(axi_araddr[1]),
        .I5(\axi_rdata_reg[31] [6]),
        .O(D[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[7]_i_1 
       (.I0(PERIOD_OUT[7]),
        .I1(\axi_rdata_reg[11] [7]),
        .I2(axi_araddr[0]),
        .I3(MAV_OUT[7]),
        .I4(axi_araddr[1]),
        .I5(\axi_rdata_reg[31] [7]),
        .O(D[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[8]_i_1 
       (.I0(PERIOD_OUT[8]),
        .I1(\axi_rdata_reg[11] [8]),
        .I2(axi_araddr[0]),
        .I3(MAV_OUT[8]),
        .I4(axi_araddr[1]),
        .I5(\axi_rdata_reg[31] [8]),
        .O(D[8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[9]_i_1 
       (.I0(PERIOD_OUT[9]),
        .I1(\axi_rdata_reg[11] [9]),
        .I2(axi_araddr[0]),
        .I3(MAV_OUT[9]),
        .I4(axi_araddr[1]),
        .I5(\axi_rdata_reg[31] [9]),
        .O(D[9]));
  LUT1 #(
    .INIT(2'h1)) 
    clk_reg_i_2
       (.I0(s00_axi_aresetn),
        .O(s00_axi_aresetn_0));
  LUT3 #(
    .INIT(8'h01)) 
    \current_freq[31]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .O(current_freq));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[0] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[0] ),
        .Q(PERIOD_OUT[0]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[10] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[10] ),
        .Q(PERIOD_OUT[10]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[11] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[11] ),
        .Q(PERIOD_OUT[11]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[12] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[12] ),
        .Q(PERIOD_OUT[12]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[13] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[13] ),
        .Q(PERIOD_OUT[13]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[14] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[14] ),
        .Q(PERIOD_OUT[14]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[15] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[15] ),
        .Q(PERIOD_OUT[15]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[16] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[16] ),
        .Q(PERIOD_OUT[16]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[17] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[17] ),
        .Q(PERIOD_OUT[17]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[18] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[18] ),
        .Q(PERIOD_OUT[18]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[19] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[19] ),
        .Q(PERIOD_OUT[19]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[1] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[1] ),
        .Q(PERIOD_OUT[1]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[20] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[20] ),
        .Q(PERIOD_OUT[20]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[21] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[21] ),
        .Q(PERIOD_OUT[21]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[22] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[22] ),
        .Q(PERIOD_OUT[22]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[23] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[23] ),
        .Q(PERIOD_OUT[23]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[24] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[24] ),
        .Q(PERIOD_OUT[24]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[25] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[25] ),
        .Q(PERIOD_OUT[25]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[26] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[26] ),
        .Q(PERIOD_OUT[26]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[27] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[27] ),
        .Q(PERIOD_OUT[27]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[28] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[28] ),
        .Q(PERIOD_OUT[28]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[29] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[29] ),
        .Q(PERIOD_OUT[29]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[2] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[2] ),
        .Q(PERIOD_OUT[2]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[30] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[30] ),
        .Q(PERIOD_OUT[30]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[31] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[31] ),
        .Q(PERIOD_OUT[31]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[3] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[3] ),
        .Q(PERIOD_OUT[3]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[4] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[4] ),
        .Q(PERIOD_OUT[4]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[5] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[5] ),
        .Q(PERIOD_OUT[5]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[6] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[6] ),
        .Q(PERIOD_OUT[6]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[7] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[7] ),
        .Q(PERIOD_OUT[7]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[8] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[8] ),
        .Q(PERIOD_OUT[8]));
  FDCE #(
    .INIT(1'b0)) 
    \current_freq_reg[9] 
       (.C(s00_axi_aclk),
        .CE(current_freq),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count_reg_n_0_[9] ),
        .Q(PERIOD_OUT[9]));
  CARRY4 pulse_count0_carry
       (.CI(1'b0),
        .CO({pulse_count0_carry_n_0,pulse_count0_carry_n_1,pulse_count0_carry_n_2,pulse_count0_carry_n_3}),
        .CYINIT(\pulse_count_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({pulse_count0_carry_n_4,pulse_count0_carry_n_5,pulse_count0_carry_n_6,pulse_count0_carry_n_7}),
        .S({\pulse_count_reg_n_0_[4] ,\pulse_count_reg_n_0_[3] ,\pulse_count_reg_n_0_[2] ,\pulse_count_reg_n_0_[1] }));
  CARRY4 pulse_count0_carry__0
       (.CI(pulse_count0_carry_n_0),
        .CO({pulse_count0_carry__0_n_0,pulse_count0_carry__0_n_1,pulse_count0_carry__0_n_2,pulse_count0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({pulse_count0_carry__0_n_4,pulse_count0_carry__0_n_5,pulse_count0_carry__0_n_6,pulse_count0_carry__0_n_7}),
        .S({\pulse_count_reg_n_0_[8] ,\pulse_count_reg_n_0_[7] ,\pulse_count_reg_n_0_[6] ,\pulse_count_reg_n_0_[5] }));
  CARRY4 pulse_count0_carry__1
       (.CI(pulse_count0_carry__0_n_0),
        .CO({pulse_count0_carry__1_n_0,pulse_count0_carry__1_n_1,pulse_count0_carry__1_n_2,pulse_count0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({pulse_count0_carry__1_n_4,pulse_count0_carry__1_n_5,pulse_count0_carry__1_n_6,pulse_count0_carry__1_n_7}),
        .S({\pulse_count_reg_n_0_[12] ,\pulse_count_reg_n_0_[11] ,\pulse_count_reg_n_0_[10] ,\pulse_count_reg_n_0_[9] }));
  CARRY4 pulse_count0_carry__2
       (.CI(pulse_count0_carry__1_n_0),
        .CO({pulse_count0_carry__2_n_0,pulse_count0_carry__2_n_1,pulse_count0_carry__2_n_2,pulse_count0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({pulse_count0_carry__2_n_4,pulse_count0_carry__2_n_5,pulse_count0_carry__2_n_6,pulse_count0_carry__2_n_7}),
        .S({\pulse_count_reg_n_0_[16] ,\pulse_count_reg_n_0_[15] ,\pulse_count_reg_n_0_[14] ,\pulse_count_reg_n_0_[13] }));
  CARRY4 pulse_count0_carry__3
       (.CI(pulse_count0_carry__2_n_0),
        .CO({pulse_count0_carry__3_n_0,pulse_count0_carry__3_n_1,pulse_count0_carry__3_n_2,pulse_count0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({pulse_count0_carry__3_n_4,pulse_count0_carry__3_n_5,pulse_count0_carry__3_n_6,pulse_count0_carry__3_n_7}),
        .S({\pulse_count_reg_n_0_[20] ,\pulse_count_reg_n_0_[19] ,\pulse_count_reg_n_0_[18] ,\pulse_count_reg_n_0_[17] }));
  CARRY4 pulse_count0_carry__4
       (.CI(pulse_count0_carry__3_n_0),
        .CO({pulse_count0_carry__4_n_0,pulse_count0_carry__4_n_1,pulse_count0_carry__4_n_2,pulse_count0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({pulse_count0_carry__4_n_4,pulse_count0_carry__4_n_5,pulse_count0_carry__4_n_6,pulse_count0_carry__4_n_7}),
        .S({\pulse_count_reg_n_0_[24] ,\pulse_count_reg_n_0_[23] ,\pulse_count_reg_n_0_[22] ,\pulse_count_reg_n_0_[21] }));
  CARRY4 pulse_count0_carry__5
       (.CI(pulse_count0_carry__4_n_0),
        .CO({pulse_count0_carry__5_n_0,pulse_count0_carry__5_n_1,pulse_count0_carry__5_n_2,pulse_count0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({pulse_count0_carry__5_n_4,pulse_count0_carry__5_n_5,pulse_count0_carry__5_n_6,pulse_count0_carry__5_n_7}),
        .S({\pulse_count_reg_n_0_[28] ,\pulse_count_reg_n_0_[27] ,\pulse_count_reg_n_0_[26] ,\pulse_count_reg_n_0_[25] }));
  CARRY4 pulse_count0_carry__6
       (.CI(pulse_count0_carry__5_n_0),
        .CO({NLW_pulse_count0_carry__6_CO_UNCONNECTED[3:2],pulse_count0_carry__6_n_2,pulse_count0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_pulse_count0_carry__6_O_UNCONNECTED[3],pulse_count0_carry__6_n_5,pulse_count0_carry__6_n_6,pulse_count0_carry__6_n_7}),
        .S({1'b0,\pulse_count_reg_n_0_[31] ,\pulse_count_reg_n_0_[30] ,\pulse_count_reg_n_0_[29] }));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h00FE)) 
    \pulse_count[0]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(\pulse_count_reg_n_0_[0] ),
        .O(\pulse_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[10]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__1_n_6),
        .O(\pulse_count[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[11]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__1_n_5),
        .O(\pulse_count[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[12]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__1_n_4),
        .O(\pulse_count[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[13]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__2_n_7),
        .O(\pulse_count[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[14]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__2_n_6),
        .O(\pulse_count[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[15]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__2_n_5),
        .O(\pulse_count[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[16]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__2_n_4),
        .O(\pulse_count[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[17]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__3_n_7),
        .O(\pulse_count[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[18]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__3_n_6),
        .O(\pulse_count[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[19]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__3_n_5),
        .O(\pulse_count[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[1]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry_n_7),
        .O(\pulse_count[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[20]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__3_n_4),
        .O(\pulse_count[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[21]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__4_n_7),
        .O(\pulse_count[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[22]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__4_n_6),
        .O(\pulse_count[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[23]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__4_n_5),
        .O(\pulse_count[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[24]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__4_n_4),
        .O(\pulse_count[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[25]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__5_n_7),
        .O(\pulse_count[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[26]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__5_n_6),
        .O(\pulse_count[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[27]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__5_n_5),
        .O(\pulse_count[27]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[28]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__5_n_4),
        .O(\pulse_count[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[29]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__6_n_7),
        .O(\pulse_count[29]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[2]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry_n_6),
        .O(\pulse_count[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[30]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__6_n_6),
        .O(\pulse_count[30]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h4444444F)) 
    \pulse_count[31]_i_1 
       (.I0(signal_state_reg_n_0),
        .I1(signal_state0_carry__0_n_2),
        .I2(\timer_1s[27]_i_2_n_0 ),
        .I3(\timer_1s[27]_i_3_n_0 ),
        .I4(\timer_1s[27]_i_4_n_0 ),
        .O(pulse_count));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[31]_i_2 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__6_n_5),
        .O(\pulse_count[31]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[3]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry_n_5),
        .O(\pulse_count[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[4]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry_n_4),
        .O(\pulse_count[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[5]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__0_n_7),
        .O(\pulse_count[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[6]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__0_n_6),
        .O(\pulse_count[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[7]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__0_n_5),
        .O(\pulse_count[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[8]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__0_n_4),
        .O(\pulse_count[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \pulse_count[9]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(pulse_count0_carry__1_n_7),
        .O(\pulse_count[9]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[0] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[0]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[10] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[10]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[10] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[11] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[11]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[11] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[12] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[12]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[12] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[13] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[13]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[13] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[14] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[14]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[14] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[15] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[15]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[15] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[16] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[16]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[16] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[17] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[17]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[17] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[18] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[18]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[18] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[19] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[19]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[19] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[1] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[1]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[20] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[20]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[20] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[21] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[21]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[21] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[22] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[22]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[22] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[23] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[23]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[23] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[24] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[24]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[24] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[25] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[25]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[25] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[26] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[26]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[26] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[27] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[27]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[27] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[28] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[28]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[28] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[29] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[29]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[29] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[2] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[2]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[30] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[30]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[30] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[31] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[31]_i_2_n_0 ),
        .Q(\pulse_count_reg_n_0_[31] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[3] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[3]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[4] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[4]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[4] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[5] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[5]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[5] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[6] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[6]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[6] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[7] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[7]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[7] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[8] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[8]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[8] ));
  FDCE #(
    .INIT(1'b0)) 
    \pulse_count_reg[9] 
       (.C(s00_axi_aclk),
        .CE(pulse_count),
        .CLR(s00_axi_aresetn_0),
        .D(\pulse_count[9]_i_1_n_0 ),
        .Q(\pulse_count_reg_n_0_[9] ));
  CARRY4 signal_state0__5_carry
       (.CI(1'b0),
        .CO({signal_state0__5_carry_n_0,signal_state0__5_carry_n_1,signal_state0__5_carry_n_2,signal_state0__5_carry_n_3}),
        .CYINIT(1'b0),
        .DI({signal_state0__5_carry_i_1_n_0,signal_state0__5_carry_i_2_n_0,signal_state0__5_carry_i_3_n_0,signal_state0__5_carry_i_4_n_0}),
        .O(NLW_signal_state0__5_carry_O_UNCONNECTED[3:0]),
        .S({signal_state0__5_carry_i_5_n_0,signal_state0__5_carry_i_6_n_0,signal_state0__5_carry_i_7_n_0,signal_state0__5_carry_i_8_n_0}));
  CARRY4 signal_state0__5_carry__0
       (.CI(signal_state0__5_carry_n_0),
        .CO({NLW_signal_state0__5_carry__0_CO_UNCONNECTED[3:1],signal_state0__5_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,signal_state0__5_carry__0_i_1_n_0}),
        .O(NLW_signal_state0__5_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,signal_state0__5_carry__0_i_2_n_0}));
  LUT2 #(
    .INIT(4'h1)) 
    signal_state0__5_carry__0_i_1
       (.I0(Q[10]),
        .I1(Q[11]),
        .O(signal_state0__5_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    signal_state0__5_carry__0_i_2
       (.I0(Q[10]),
        .I1(Q[11]),
        .O(signal_state0__5_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    signal_state0__5_carry_i_1
       (.I0(Q[8]),
        .I1(Q[9]),
        .O(signal_state0__5_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    signal_state0__5_carry_i_2
       (.I0(Q[6]),
        .I1(Q[7]),
        .O(signal_state0__5_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    signal_state0__5_carry_i_3
       (.I0(Q[5]),
        .O(signal_state0__5_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    signal_state0__5_carry_i_4
       (.I0(Q[2]),
        .I1(Q[3]),
        .O(signal_state0__5_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    signal_state0__5_carry_i_5
       (.I0(Q[8]),
        .I1(Q[9]),
        .O(signal_state0__5_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    signal_state0__5_carry_i_6
       (.I0(Q[6]),
        .I1(Q[7]),
        .O(signal_state0__5_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    signal_state0__5_carry_i_7
       (.I0(Q[5]),
        .I1(Q[4]),
        .O(signal_state0__5_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    signal_state0__5_carry_i_8
       (.I0(Q[2]),
        .I1(Q[3]),
        .O(signal_state0__5_carry_i_8_n_0));
  CARRY4 signal_state0_carry
       (.CI(1'b0),
        .CO({signal_state0_carry_n_0,signal_state0_carry_n_1,signal_state0_carry_n_2,signal_state0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({signal_state0_carry_i_1_n_0,Q[5],signal_state0_carry_i_2_n_0,signal_state0_carry_i_3_n_0}),
        .O(NLW_signal_state0_carry_O_UNCONNECTED[3:0]),
        .S({signal_state0_carry_i_4_n_0,signal_state0_carry_i_5_n_0,signal_state0_carry_i_6_n_0,signal_state0_carry_i_7_n_0}));
  CARRY4 signal_state0_carry__0
       (.CI(signal_state0_carry_n_0),
        .CO({NLW_signal_state0_carry__0_CO_UNCONNECTED[3:2],signal_state0_carry__0_n_2,signal_state0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,signal_state0_carry__0_i_1_n_0,signal_state0_carry__0_i_2_n_0}),
        .O(NLW_signal_state0_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,signal_state0_carry__0_i_3_n_0,signal_state0_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    signal_state0_carry__0_i_1
       (.I0(Q[10]),
        .I1(Q[11]),
        .O(signal_state0_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    signal_state0_carry__0_i_2
       (.I0(Q[8]),
        .I1(Q[9]),
        .O(signal_state0_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    signal_state0_carry__0_i_3
       (.I0(Q[11]),
        .I1(Q[10]),
        .O(signal_state0_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    signal_state0_carry__0_i_4
       (.I0(Q[8]),
        .I1(Q[9]),
        .O(signal_state0_carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    signal_state0_carry_i_1
       (.I0(Q[6]),
        .I1(Q[7]),
        .O(signal_state0_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    signal_state0_carry_i_2
       (.I0(Q[2]),
        .I1(Q[3]),
        .O(signal_state0_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    signal_state0_carry_i_3
       (.I0(Q[0]),
        .I1(Q[1]),
        .O(signal_state0_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    signal_state0_carry_i_4
       (.I0(Q[7]),
        .I1(Q[6]),
        .O(signal_state0_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    signal_state0_carry_i_5
       (.I0(Q[4]),
        .I1(Q[5]),
        .O(signal_state0_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    signal_state0_carry_i_6
       (.I0(Q[3]),
        .I1(Q[2]),
        .O(signal_state0_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    signal_state0_carry_i_7
       (.I0(Q[0]),
        .I1(Q[1]),
        .O(signal_state0_carry_i_7_n_0));
  LUT3 #(
    .INIT(8'h74)) 
    signal_state_i_1
       (.I0(signal_state0__5_carry__0_n_3),
        .I1(signal_state_reg_n_0),
        .I2(signal_state0_carry__0_n_2),
        .O(signal_state_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    signal_state_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(signal_state_i_1_n_0),
        .Q(signal_state_reg_n_0));
  CARRY4 timer_1s0_carry
       (.CI(1'b0),
        .CO({timer_1s0_carry_n_0,timer_1s0_carry_n_1,timer_1s0_carry_n_2,timer_1s0_carry_n_3}),
        .CYINIT(\timer_1s_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[4:1]),
        .S({\timer_1s_reg_n_0_[4] ,\timer_1s_reg_n_0_[3] ,\timer_1s_reg_n_0_[2] ,\timer_1s_reg_n_0_[1] }));
  CARRY4 timer_1s0_carry__0
       (.CI(timer_1s0_carry_n_0),
        .CO({timer_1s0_carry__0_n_0,timer_1s0_carry__0_n_1,timer_1s0_carry__0_n_2,timer_1s0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[8:5]),
        .S({\timer_1s_reg_n_0_[8] ,\timer_1s_reg_n_0_[7] ,\timer_1s_reg_n_0_[6] ,\timer_1s_reg_n_0_[5] }));
  CARRY4 timer_1s0_carry__1
       (.CI(timer_1s0_carry__0_n_0),
        .CO({timer_1s0_carry__1_n_0,timer_1s0_carry__1_n_1,timer_1s0_carry__1_n_2,timer_1s0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[12:9]),
        .S({\timer_1s_reg_n_0_[12] ,\timer_1s_reg_n_0_[11] ,\timer_1s_reg_n_0_[10] ,\timer_1s_reg_n_0_[9] }));
  CARRY4 timer_1s0_carry__2
       (.CI(timer_1s0_carry__1_n_0),
        .CO({timer_1s0_carry__2_n_0,timer_1s0_carry__2_n_1,timer_1s0_carry__2_n_2,timer_1s0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[16:13]),
        .S({\timer_1s_reg_n_0_[16] ,\timer_1s_reg_n_0_[15] ,\timer_1s_reg_n_0_[14] ,\timer_1s_reg_n_0_[13] }));
  CARRY4 timer_1s0_carry__3
       (.CI(timer_1s0_carry__2_n_0),
        .CO({timer_1s0_carry__3_n_0,timer_1s0_carry__3_n_1,timer_1s0_carry__3_n_2,timer_1s0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[20:17]),
        .S({\timer_1s_reg_n_0_[20] ,\timer_1s_reg_n_0_[19] ,\timer_1s_reg_n_0_[18] ,\timer_1s_reg_n_0_[17] }));
  CARRY4 timer_1s0_carry__4
       (.CI(timer_1s0_carry__3_n_0),
        .CO({timer_1s0_carry__4_n_0,timer_1s0_carry__4_n_1,timer_1s0_carry__4_n_2,timer_1s0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[24:21]),
        .S({\timer_1s_reg_n_0_[24] ,\timer_1s_reg_n_0_[23] ,\timer_1s_reg_n_0_[22] ,\timer_1s_reg_n_0_[21] }));
  CARRY4 timer_1s0_carry__5
       (.CI(timer_1s0_carry__4_n_0),
        .CO({NLW_timer_1s0_carry__5_CO_UNCONNECTED[3:2],timer_1s0_carry__5_n_2,timer_1s0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_timer_1s0_carry__5_O_UNCONNECTED[3],data0[27:25]}),
        .S({1'b0,\timer_1s_reg_n_0_[27] ,\timer_1s_reg_n_0_[26] ,\timer_1s_reg_n_0_[25] }));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \timer_1s[0]_i_1 
       (.I0(\timer_1s_reg_n_0_[0] ),
        .O(timer_1s[0]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[10]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[10]),
        .O(timer_1s[10]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[11]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[11]),
        .O(timer_1s[11]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[12]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[12]),
        .O(timer_1s[12]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[13]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[13]),
        .O(timer_1s[13]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[14]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[14]),
        .O(timer_1s[14]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[15]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[15]),
        .O(timer_1s[15]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[16]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[16]),
        .O(timer_1s[16]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[17]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[17]),
        .O(timer_1s[17]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[18]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[18]),
        .O(timer_1s[18]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[19]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[19]),
        .O(timer_1s[19]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[1]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[1]),
        .O(timer_1s[1]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[20]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[20]),
        .O(timer_1s[20]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[21]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[21]),
        .O(timer_1s[21]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[22]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[22]),
        .O(timer_1s[22]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[23]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[23]),
        .O(timer_1s[23]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[24]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[24]),
        .O(timer_1s[24]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[25]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[25]),
        .O(timer_1s[25]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[26]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[26]),
        .O(timer_1s[26]));
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[27]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[27]),
        .O(timer_1s[27]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFBFFFFFF)) 
    \timer_1s[27]_i_2 
       (.I0(\timer_1s[27]_i_5_n_0 ),
        .I1(\timer_1s_reg_n_0_[21] ),
        .I2(\timer_1s_reg_n_0_[20] ),
        .I3(\timer_1s_reg_n_0_[23] ),
        .I4(\timer_1s_reg_n_0_[22] ),
        .I5(\timer_1s[27]_i_6_n_0 ),
        .O(\timer_1s[27]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \timer_1s[27]_i_3 
       (.I0(\timer_1s_reg_n_0_[6] ),
        .I1(\timer_1s_reg_n_0_[7] ),
        .I2(\timer_1s_reg_n_0_[4] ),
        .I3(\timer_1s_reg_n_0_[5] ),
        .I4(\timer_1s[27]_i_7_n_0 ),
        .O(\timer_1s[27]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFF7)) 
    \timer_1s[27]_i_4 
       (.I0(\timer_1s_reg_n_0_[14] ),
        .I1(\timer_1s_reg_n_0_[15] ),
        .I2(\timer_1s_reg_n_0_[12] ),
        .I3(\timer_1s_reg_n_0_[13] ),
        .I4(\timer_1s[27]_i_8_n_0 ),
        .O(\timer_1s[27]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFF7F)) 
    \timer_1s[27]_i_5 
       (.I0(\timer_1s_reg_n_0_[25] ),
        .I1(\timer_1s_reg_n_0_[24] ),
        .I2(\timer_1s_reg_n_0_[27] ),
        .I3(\timer_1s_reg_n_0_[26] ),
        .O(\timer_1s[27]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \timer_1s[27]_i_6 
       (.I0(\timer_1s_reg_n_0_[1] ),
        .I1(\timer_1s_reg_n_0_[0] ),
        .I2(\timer_1s_reg_n_0_[3] ),
        .I3(\timer_1s_reg_n_0_[2] ),
        .O(\timer_1s[27]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hFFFD)) 
    \timer_1s[27]_i_7 
       (.I0(\timer_1s_reg_n_0_[8] ),
        .I1(\timer_1s_reg_n_0_[9] ),
        .I2(\timer_1s_reg_n_0_[11] ),
        .I3(\timer_1s_reg_n_0_[10] ),
        .O(\timer_1s[27]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFF7F)) 
    \timer_1s[27]_i_8 
       (.I0(\timer_1s_reg_n_0_[17] ),
        .I1(\timer_1s_reg_n_0_[16] ),
        .I2(\timer_1s_reg_n_0_[19] ),
        .I3(\timer_1s_reg_n_0_[18] ),
        .O(\timer_1s[27]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[2]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[2]),
        .O(timer_1s[2]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[3]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[3]),
        .O(timer_1s[3]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[4]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[4]),
        .O(timer_1s[4]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[5]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[5]),
        .O(timer_1s[5]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[6]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[6]),
        .O(timer_1s[6]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[7]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[7]),
        .O(timer_1s[7]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[8]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[8]),
        .O(timer_1s[8]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'hFE00)) 
    \timer_1s[9]_i_1 
       (.I0(\timer_1s[27]_i_2_n_0 ),
        .I1(\timer_1s[27]_i_3_n_0 ),
        .I2(\timer_1s[27]_i_4_n_0 ),
        .I3(data0[9]),
        .O(timer_1s[9]));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[0]),
        .Q(\timer_1s_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[10] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[10]),
        .Q(\timer_1s_reg_n_0_[10] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[11] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[11]),
        .Q(\timer_1s_reg_n_0_[11] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[12] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[12]),
        .Q(\timer_1s_reg_n_0_[12] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[13] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[13]),
        .Q(\timer_1s_reg_n_0_[13] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[14] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[14]),
        .Q(\timer_1s_reg_n_0_[14] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[15] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[15]),
        .Q(\timer_1s_reg_n_0_[15] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[16] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[16]),
        .Q(\timer_1s_reg_n_0_[16] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[17] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[17]),
        .Q(\timer_1s_reg_n_0_[17] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[18] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[18]),
        .Q(\timer_1s_reg_n_0_[18] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[19] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[19]),
        .Q(\timer_1s_reg_n_0_[19] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[1]),
        .Q(\timer_1s_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[20] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[20]),
        .Q(\timer_1s_reg_n_0_[20] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[21] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[21]),
        .Q(\timer_1s_reg_n_0_[21] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[22] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[22]),
        .Q(\timer_1s_reg_n_0_[22] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[23] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[23]),
        .Q(\timer_1s_reg_n_0_[23] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[24] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[24]),
        .Q(\timer_1s_reg_n_0_[24] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[25] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[25]),
        .Q(\timer_1s_reg_n_0_[25] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[26] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[26]),
        .Q(\timer_1s_reg_n_0_[26] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[27] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[27]),
        .Q(\timer_1s_reg_n_0_[27] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[2]),
        .Q(\timer_1s_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[3]),
        .Q(\timer_1s_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[4]),
        .Q(\timer_1s_reg_n_0_[4] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[5] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[5]),
        .Q(\timer_1s_reg_n_0_[5] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[6] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[6]),
        .Q(\timer_1s_reg_n_0_[6] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[7] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[7]),
        .Q(\timer_1s_reg_n_0_[7] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[8] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[8]),
        .Q(\timer_1s_reg_n_0_[8] ));
  FDCE #(
    .INIT(1'b0)) 
    \timer_1s_reg[9] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(timer_1s[9]),
        .Q(\timer_1s_reg_n_0_[9] ));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_MovingAverage
   (MAV_OUT,
    drdy_d4,
    s00_axi_aclk,
    \r3_reg[0]_0 ,
    Q);
  output [11:0]MAV_OUT;
  input drdy_d4;
  input s00_axi_aclk;
  input \r3_reg[0]_0 ;
  input [11:0]Q;

  wire [11:0]MAV_OUT;
  wire [11:0]Q;
  wire drdy_d4;
  wire en_prev;
  wire [11:0]r0;
  wire \r0[11]_i_1_n_0 ;
  wire [11:0]r1;
  wire [11:0]r2;
  wire [11:0]r3;
  wire \r3_reg[0]_0 ;
  wire s00_axi_aclk;
  wire sum_total__2_carry__0_i_10_n_0;
  wire sum_total__2_carry__0_i_11_n_0;
  wire sum_total__2_carry__0_i_12_n_0;
  wire sum_total__2_carry__0_i_1_n_0;
  wire sum_total__2_carry__0_i_2_n_0;
  wire sum_total__2_carry__0_i_3_n_0;
  wire sum_total__2_carry__0_i_4_n_0;
  wire sum_total__2_carry__0_i_5_n_0;
  wire sum_total__2_carry__0_i_6_n_0;
  wire sum_total__2_carry__0_i_7_n_0;
  wire sum_total__2_carry__0_i_8_n_0;
  wire sum_total__2_carry__0_i_9_n_0;
  wire sum_total__2_carry__0_n_0;
  wire sum_total__2_carry__0_n_1;
  wire sum_total__2_carry__0_n_2;
  wire sum_total__2_carry__0_n_3;
  wire sum_total__2_carry__1_i_10_n_0;
  wire sum_total__2_carry__1_i_11_n_0;
  wire sum_total__2_carry__1_i_12_n_0;
  wire sum_total__2_carry__1_i_1_n_0;
  wire sum_total__2_carry__1_i_2_n_0;
  wire sum_total__2_carry__1_i_3_n_0;
  wire sum_total__2_carry__1_i_4_n_0;
  wire sum_total__2_carry__1_i_5_n_0;
  wire sum_total__2_carry__1_i_6_n_0;
  wire sum_total__2_carry__1_i_7_n_0;
  wire sum_total__2_carry__1_i_8_n_0;
  wire sum_total__2_carry__1_i_9_n_0;
  wire sum_total__2_carry__1_n_0;
  wire sum_total__2_carry__1_n_1;
  wire sum_total__2_carry__1_n_2;
  wire sum_total__2_carry__1_n_3;
  wire sum_total__2_carry__2_i_1_n_0;
  wire sum_total__2_carry__2_i_2_n_0;
  wire sum_total__2_carry__2_i_3_n_0;
  wire sum_total__2_carry_i_1_n_0;
  wire sum_total__2_carry_i_2_n_0;
  wire sum_total__2_carry_i_3_n_0;
  wire sum_total__2_carry_i_4_n_0;
  wire sum_total__2_carry_i_5_n_0;
  wire sum_total__2_carry_i_6_n_0;
  wire sum_total__2_carry_i_7_n_0;
  wire sum_total__2_carry_i_8_n_0;
  wire sum_total__2_carry_i_9_n_0;
  wire sum_total__2_carry_n_0;
  wire sum_total__2_carry_n_1;
  wire sum_total__2_carry_n_2;
  wire sum_total__2_carry_n_3;
  wire [1:0]NLW_sum_total__2_carry_O_UNCONNECTED;
  wire [3:0]NLW_sum_total__2_carry__2_CO_UNCONNECTED;
  wire [3:1]NLW_sum_total__2_carry__2_O_UNCONNECTED;

  FDCE #(
    .INIT(1'b0)) 
    en_prev_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(\r3_reg[0]_0 ),
        .D(drdy_d4),
        .Q(en_prev));
  LUT2 #(
    .INIT(4'h2)) 
    \r0[11]_i_1 
       (.I0(drdy_d4),
        .I1(en_prev),
        .O(\r0[11]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \r0_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(Q[0]),
        .Q(r0[0]));
  FDCE #(
    .INIT(1'b0)) 
    \r0_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(Q[10]),
        .Q(r0[10]));
  FDCE #(
    .INIT(1'b0)) 
    \r0_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(Q[11]),
        .Q(r0[11]));
  FDCE #(
    .INIT(1'b0)) 
    \r0_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(Q[1]),
        .Q(r0[1]));
  FDCE #(
    .INIT(1'b0)) 
    \r0_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(Q[2]),
        .Q(r0[2]));
  FDCE #(
    .INIT(1'b0)) 
    \r0_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(Q[3]),
        .Q(r0[3]));
  FDCE #(
    .INIT(1'b0)) 
    \r0_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(Q[4]),
        .Q(r0[4]));
  FDCE #(
    .INIT(1'b0)) 
    \r0_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(Q[5]),
        .Q(r0[5]));
  FDCE #(
    .INIT(1'b0)) 
    \r0_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(Q[6]),
        .Q(r0[6]));
  FDCE #(
    .INIT(1'b0)) 
    \r0_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(Q[7]),
        .Q(r0[7]));
  FDCE #(
    .INIT(1'b0)) 
    \r0_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(Q[8]),
        .Q(r0[8]));
  FDCE #(
    .INIT(1'b0)) 
    \r0_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(Q[9]),
        .Q(r0[9]));
  FDCE #(
    .INIT(1'b0)) 
    \r1_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r0[0]),
        .Q(r1[0]));
  FDCE #(
    .INIT(1'b0)) 
    \r1_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r0[10]),
        .Q(r1[10]));
  FDCE #(
    .INIT(1'b0)) 
    \r1_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r0[11]),
        .Q(r1[11]));
  FDCE #(
    .INIT(1'b0)) 
    \r1_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r0[1]),
        .Q(r1[1]));
  FDCE #(
    .INIT(1'b0)) 
    \r1_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r0[2]),
        .Q(r1[2]));
  FDCE #(
    .INIT(1'b0)) 
    \r1_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r0[3]),
        .Q(r1[3]));
  FDCE #(
    .INIT(1'b0)) 
    \r1_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r0[4]),
        .Q(r1[4]));
  FDCE #(
    .INIT(1'b0)) 
    \r1_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r0[5]),
        .Q(r1[5]));
  FDCE #(
    .INIT(1'b0)) 
    \r1_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r0[6]),
        .Q(r1[6]));
  FDCE #(
    .INIT(1'b0)) 
    \r1_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r0[7]),
        .Q(r1[7]));
  FDCE #(
    .INIT(1'b0)) 
    \r1_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r0[8]),
        .Q(r1[8]));
  FDCE #(
    .INIT(1'b0)) 
    \r1_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r0[9]),
        .Q(r1[9]));
  FDCE #(
    .INIT(1'b0)) 
    \r2_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r1[0]),
        .Q(r2[0]));
  FDCE #(
    .INIT(1'b0)) 
    \r2_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r1[10]),
        .Q(r2[10]));
  FDCE #(
    .INIT(1'b0)) 
    \r2_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r1[11]),
        .Q(r2[11]));
  FDCE #(
    .INIT(1'b0)) 
    \r2_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r1[1]),
        .Q(r2[1]));
  FDCE #(
    .INIT(1'b0)) 
    \r2_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r1[2]),
        .Q(r2[2]));
  FDCE #(
    .INIT(1'b0)) 
    \r2_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r1[3]),
        .Q(r2[3]));
  FDCE #(
    .INIT(1'b0)) 
    \r2_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r1[4]),
        .Q(r2[4]));
  FDCE #(
    .INIT(1'b0)) 
    \r2_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r1[5]),
        .Q(r2[5]));
  FDCE #(
    .INIT(1'b0)) 
    \r2_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r1[6]),
        .Q(r2[6]));
  FDCE #(
    .INIT(1'b0)) 
    \r2_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r1[7]),
        .Q(r2[7]));
  FDCE #(
    .INIT(1'b0)) 
    \r2_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r1[8]),
        .Q(r2[8]));
  FDCE #(
    .INIT(1'b0)) 
    \r2_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r1[9]),
        .Q(r2[9]));
  FDCE #(
    .INIT(1'b0)) 
    \r3_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r2[0]),
        .Q(r3[0]));
  FDCE #(
    .INIT(1'b0)) 
    \r3_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r2[10]),
        .Q(r3[10]));
  FDCE #(
    .INIT(1'b0)) 
    \r3_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r2[11]),
        .Q(r3[11]));
  FDCE #(
    .INIT(1'b0)) 
    \r3_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r2[1]),
        .Q(r3[1]));
  FDCE #(
    .INIT(1'b0)) 
    \r3_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r2[2]),
        .Q(r3[2]));
  FDCE #(
    .INIT(1'b0)) 
    \r3_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r2[3]),
        .Q(r3[3]));
  FDCE #(
    .INIT(1'b0)) 
    \r3_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r2[4]),
        .Q(r3[4]));
  FDCE #(
    .INIT(1'b0)) 
    \r3_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r2[5]),
        .Q(r3[5]));
  FDCE #(
    .INIT(1'b0)) 
    \r3_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r2[6]),
        .Q(r3[6]));
  FDCE #(
    .INIT(1'b0)) 
    \r3_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r2[7]),
        .Q(r3[7]));
  FDCE #(
    .INIT(1'b0)) 
    \r3_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r2[8]),
        .Q(r3[8]));
  FDCE #(
    .INIT(1'b0)) 
    \r3_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\r0[11]_i_1_n_0 ),
        .CLR(\r3_reg[0]_0 ),
        .D(r2[9]),
        .Q(r3[9]));
  CARRY4 sum_total__2_carry
       (.CI(1'b0),
        .CO({sum_total__2_carry_n_0,sum_total__2_carry_n_1,sum_total__2_carry_n_2,sum_total__2_carry_n_3}),
        .CYINIT(1'b0),
        .DI({sum_total__2_carry_i_1_n_0,sum_total__2_carry_i_2_n_0,sum_total__2_carry_i_3_n_0,r0[0]}),
        .O({MAV_OUT[1:0],NLW_sum_total__2_carry_O_UNCONNECTED[1:0]}),
        .S({sum_total__2_carry_i_4_n_0,sum_total__2_carry_i_5_n_0,sum_total__2_carry_i_6_n_0,sum_total__2_carry_i_7_n_0}));
  CARRY4 sum_total__2_carry__0
       (.CI(sum_total__2_carry_n_0),
        .CO({sum_total__2_carry__0_n_0,sum_total__2_carry__0_n_1,sum_total__2_carry__0_n_2,sum_total__2_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({sum_total__2_carry__0_i_1_n_0,sum_total__2_carry__0_i_2_n_0,sum_total__2_carry__0_i_3_n_0,sum_total__2_carry__0_i_4_n_0}),
        .O(MAV_OUT[5:2]),
        .S({sum_total__2_carry__0_i_5_n_0,sum_total__2_carry__0_i_6_n_0,sum_total__2_carry__0_i_7_n_0,sum_total__2_carry__0_i_8_n_0}));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    sum_total__2_carry__0_i_1
       (.I0(r0[6]),
        .I1(sum_total__2_carry__0_i_9_n_0),
        .I2(r3[5]),
        .I3(r2[5]),
        .I4(r1[5]),
        .O(sum_total__2_carry__0_i_1_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_total__2_carry__0_i_10
       (.I0(r3[5]),
        .I1(r1[5]),
        .I2(r2[5]),
        .O(sum_total__2_carry__0_i_10_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_total__2_carry__0_i_11
       (.I0(r3[4]),
        .I1(r1[4]),
        .I2(r2[4]),
        .O(sum_total__2_carry__0_i_11_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_total__2_carry__0_i_12
       (.I0(r3[7]),
        .I1(r1[7]),
        .I2(r2[7]),
        .O(sum_total__2_carry__0_i_12_n_0));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    sum_total__2_carry__0_i_2
       (.I0(r0[5]),
        .I1(sum_total__2_carry__0_i_10_n_0),
        .I2(r3[4]),
        .I3(r2[4]),
        .I4(r1[4]),
        .O(sum_total__2_carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    sum_total__2_carry__0_i_3
       (.I0(r0[4]),
        .I1(sum_total__2_carry__0_i_11_n_0),
        .I2(r3[3]),
        .I3(r2[3]),
        .I4(r1[3]),
        .O(sum_total__2_carry__0_i_3_n_0));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    sum_total__2_carry__0_i_4
       (.I0(r0[3]),
        .I1(sum_total__2_carry_i_9_n_0),
        .I2(r3[2]),
        .I3(r2[2]),
        .I4(r1[2]),
        .O(sum_total__2_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    sum_total__2_carry__0_i_5
       (.I0(sum_total__2_carry__0_i_1_n_0),
        .I1(sum_total__2_carry__0_i_12_n_0),
        .I2(r0[7]),
        .I3(r1[6]),
        .I4(r2[6]),
        .I5(r3[6]),
        .O(sum_total__2_carry__0_i_5_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    sum_total__2_carry__0_i_6
       (.I0(sum_total__2_carry__0_i_2_n_0),
        .I1(sum_total__2_carry__0_i_9_n_0),
        .I2(r0[6]),
        .I3(r1[5]),
        .I4(r2[5]),
        .I5(r3[5]),
        .O(sum_total__2_carry__0_i_6_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    sum_total__2_carry__0_i_7
       (.I0(sum_total__2_carry__0_i_3_n_0),
        .I1(sum_total__2_carry__0_i_10_n_0),
        .I2(r0[5]),
        .I3(r1[4]),
        .I4(r2[4]),
        .I5(r3[4]),
        .O(sum_total__2_carry__0_i_7_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    sum_total__2_carry__0_i_8
       (.I0(sum_total__2_carry__0_i_4_n_0),
        .I1(sum_total__2_carry__0_i_11_n_0),
        .I2(r0[4]),
        .I3(r1[3]),
        .I4(r2[3]),
        .I5(r3[3]),
        .O(sum_total__2_carry__0_i_8_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_total__2_carry__0_i_9
       (.I0(r3[6]),
        .I1(r1[6]),
        .I2(r2[6]),
        .O(sum_total__2_carry__0_i_9_n_0));
  CARRY4 sum_total__2_carry__1
       (.CI(sum_total__2_carry__0_n_0),
        .CO({sum_total__2_carry__1_n_0,sum_total__2_carry__1_n_1,sum_total__2_carry__1_n_2,sum_total__2_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({sum_total__2_carry__1_i_1_n_0,sum_total__2_carry__1_i_2_n_0,sum_total__2_carry__1_i_3_n_0,sum_total__2_carry__1_i_4_n_0}),
        .O(MAV_OUT[9:6]),
        .S({sum_total__2_carry__1_i_5_n_0,sum_total__2_carry__1_i_6_n_0,sum_total__2_carry__1_i_7_n_0,sum_total__2_carry__1_i_8_n_0}));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    sum_total__2_carry__1_i_1
       (.I0(r0[10]),
        .I1(sum_total__2_carry__1_i_9_n_0),
        .I2(r3[9]),
        .I3(r2[9]),
        .I4(r1[9]),
        .O(sum_total__2_carry__1_i_1_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_total__2_carry__1_i_10
       (.I0(r3[9]),
        .I1(r1[9]),
        .I2(r2[9]),
        .O(sum_total__2_carry__1_i_10_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_total__2_carry__1_i_11
       (.I0(r3[8]),
        .I1(r1[8]),
        .I2(r2[8]),
        .O(sum_total__2_carry__1_i_11_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_total__2_carry__1_i_12
       (.I0(r3[11]),
        .I1(r1[11]),
        .I2(r2[11]),
        .O(sum_total__2_carry__1_i_12_n_0));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    sum_total__2_carry__1_i_2
       (.I0(r0[9]),
        .I1(sum_total__2_carry__1_i_10_n_0),
        .I2(r3[8]),
        .I3(r2[8]),
        .I4(r1[8]),
        .O(sum_total__2_carry__1_i_2_n_0));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    sum_total__2_carry__1_i_3
       (.I0(r0[8]),
        .I1(sum_total__2_carry__1_i_11_n_0),
        .I2(r3[7]),
        .I3(r2[7]),
        .I4(r1[7]),
        .O(sum_total__2_carry__1_i_3_n_0));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    sum_total__2_carry__1_i_4
       (.I0(r0[7]),
        .I1(sum_total__2_carry__0_i_12_n_0),
        .I2(r3[6]),
        .I3(r2[6]),
        .I4(r1[6]),
        .O(sum_total__2_carry__1_i_4_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    sum_total__2_carry__1_i_5
       (.I0(sum_total__2_carry__1_i_1_n_0),
        .I1(sum_total__2_carry__1_i_12_n_0),
        .I2(r0[11]),
        .I3(r1[10]),
        .I4(r2[10]),
        .I5(r3[10]),
        .O(sum_total__2_carry__1_i_5_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    sum_total__2_carry__1_i_6
       (.I0(sum_total__2_carry__1_i_2_n_0),
        .I1(sum_total__2_carry__1_i_9_n_0),
        .I2(r0[10]),
        .I3(r1[9]),
        .I4(r2[9]),
        .I5(r3[9]),
        .O(sum_total__2_carry__1_i_6_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    sum_total__2_carry__1_i_7
       (.I0(sum_total__2_carry__1_i_3_n_0),
        .I1(sum_total__2_carry__1_i_10_n_0),
        .I2(r0[9]),
        .I3(r1[8]),
        .I4(r2[8]),
        .I5(r3[8]),
        .O(sum_total__2_carry__1_i_7_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    sum_total__2_carry__1_i_8
       (.I0(sum_total__2_carry__1_i_4_n_0),
        .I1(sum_total__2_carry__1_i_11_n_0),
        .I2(r0[8]),
        .I3(r1[7]),
        .I4(r2[7]),
        .I5(r3[7]),
        .O(sum_total__2_carry__1_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'h96)) 
    sum_total__2_carry__1_i_9
       (.I0(r3[10]),
        .I1(r1[10]),
        .I2(r2[10]),
        .O(sum_total__2_carry__1_i_9_n_0));
  CARRY4 sum_total__2_carry__2
       (.CI(sum_total__2_carry__1_n_0),
        .CO({NLW_sum_total__2_carry__2_CO_UNCONNECTED[3:2],MAV_OUT[11],NLW_sum_total__2_carry__2_CO_UNCONNECTED[0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,sum_total__2_carry__2_i_1_n_0}),
        .O({NLW_sum_total__2_carry__2_O_UNCONNECTED[3:1],MAV_OUT[10]}),
        .S({1'b0,1'b0,1'b1,sum_total__2_carry__2_i_2_n_0}));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    sum_total__2_carry__2_i_1
       (.I0(r0[11]),
        .I1(sum_total__2_carry__1_i_12_n_0),
        .I2(r3[10]),
        .I3(r2[10]),
        .I4(r1[10]),
        .O(sum_total__2_carry__2_i_1_n_0));
  LUT5 #(
    .INIT(32'h177E7EE8)) 
    sum_total__2_carry__2_i_2
       (.I0(sum_total__2_carry__2_i_3_n_0),
        .I1(r0[11]),
        .I2(r3[11]),
        .I3(r2[11]),
        .I4(r1[11]),
        .O(sum_total__2_carry__2_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    sum_total__2_carry__2_i_3
       (.I0(r1[10]),
        .I1(r2[10]),
        .I2(r3[10]),
        .O(sum_total__2_carry__2_i_3_n_0));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    sum_total__2_carry_i_1
       (.I0(r0[2]),
        .I1(sum_total__2_carry_i_8_n_0),
        .I2(r3[1]),
        .I3(r2[1]),
        .I4(r1[1]),
        .O(sum_total__2_carry_i_1_n_0));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    sum_total__2_carry_i_2
       (.I0(r3[1]),
        .I1(r2[1]),
        .I2(r1[1]),
        .I3(r0[2]),
        .I4(sum_total__2_carry_i_8_n_0),
        .O(sum_total__2_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    sum_total__2_carry_i_3
       (.I0(r2[1]),
        .I1(r1[1]),
        .I2(r3[1]),
        .I3(r0[1]),
        .O(sum_total__2_carry_i_3_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    sum_total__2_carry_i_4
       (.I0(sum_total__2_carry_i_1_n_0),
        .I1(sum_total__2_carry_i_9_n_0),
        .I2(r0[3]),
        .I3(r1[2]),
        .I4(r2[2]),
        .I5(r3[2]),
        .O(sum_total__2_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h6999999699969666)) 
    sum_total__2_carry_i_5
       (.I0(sum_total__2_carry_i_8_n_0),
        .I1(r0[2]),
        .I2(r3[1]),
        .I3(r1[1]),
        .I4(r2[1]),
        .I5(r0[1]),
        .O(sum_total__2_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h566A)) 
    sum_total__2_carry_i_6
       (.I0(sum_total__2_carry_i_3_n_0),
        .I1(r3[0]),
        .I2(r2[0]),
        .I3(r1[0]),
        .O(sum_total__2_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    sum_total__2_carry_i_7
       (.I0(r2[0]),
        .I1(r1[0]),
        .I2(r3[0]),
        .I3(r0[0]),
        .O(sum_total__2_carry_i_7_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_total__2_carry_i_8
       (.I0(r3[2]),
        .I1(r1[2]),
        .I2(r2[2]),
        .O(sum_total__2_carry_i_8_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_total__2_carry_i_9
       (.I0(r3[3]),
        .I1(r1[3]),
        .I2(r2[3]),
        .O(sum_total__2_carry_i_9_n_0));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Prescaler
   (sample_tick,
    sclk,
    s00_axi_aclk,
    sample_tick_reg_0);
  output sample_tick;
  output sclk;
  input s00_axi_aclk;
  input sample_tick_reg_0;

  wire clk_reg_i_1_n_0;
  wire [2:0]count;
  wire \count[0]_i_1_n_0 ;
  wire \count[1]_i_1_n_0 ;
  wire \count[2]_i_1_n_0 ;
  wire s00_axi_aclk;
  wire sample_tick;
  wire sample_tick__0_n_0;
  wire sample_tick_reg_0;
  wire sclk;

  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT4 #(
    .INIT(16'hFB04)) 
    clk_reg_i_1
       (.I0(count[1]),
        .I1(count[2]),
        .I2(count[0]),
        .I3(sclk),
        .O(clk_reg_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    clk_reg_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sample_tick_reg_0),
        .D(clk_reg_i_1_n_0),
        .Q(sclk));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'h0B)) 
    \count[0]_i_1 
       (.I0(count[1]),
        .I1(count[2]),
        .I2(count[0]),
        .O(\count[0]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \count[1]_i_1 
       (.I0(count[1]),
        .I1(count[0]),
        .O(\count[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'h68)) 
    \count[2]_i_1 
       (.I0(count[1]),
        .I1(count[0]),
        .I2(count[2]),
        .O(\count[2]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \count_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sample_tick_reg_0),
        .D(\count[0]_i_1_n_0 ),
        .Q(count[0]));
  FDCE #(
    .INIT(1'b0)) 
    \count_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sample_tick_reg_0),
        .D(\count[1]_i_1_n_0 ),
        .Q(count[1]));
  FDCE #(
    .INIT(1'b0)) 
    \count_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sample_tick_reg_0),
        .D(\count[2]_i_1_n_0 ),
        .Q(count[2]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT4 #(
    .INIT(16'h0010)) 
    sample_tick__0
       (.I0(count[1]),
        .I1(count[0]),
        .I2(count[2]),
        .I3(sclk),
        .O(sample_tick__0_n_0));
  FDCE sample_tick_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sample_tick_reg_0),
        .D(sample_tick__0_n_0),
        .Q(sample_tick));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ShiftRegister
   (p_0_in,
    Q,
    \bit_count_reg[0]_0 ,
    E,
    s00_axi_aclk,
    \bit_count_reg[0]_1 ,
    sdata,
    \bit_count_reg[4]_0 );
  output p_0_in;
  output [11:0]Q;
  input \bit_count_reg[0]_0 ;
  input [0:0]E;
  input s00_axi_aclk;
  input \bit_count_reg[0]_1 ;
  input sdata;
  input [0:0]\bit_count_reg[4]_0 ;

  wire [0:0]E;
  wire [11:0]Q;
  wire \bit_count[0]_i_1_n_0 ;
  wire \bit_count[1]_i_1_n_0 ;
  wire \bit_count[2]_i_1_n_0 ;
  wire \bit_count[3]_i_1_n_0 ;
  wire \bit_count[4]_i_2_n_0 ;
  wire [4:0]bit_count_reg;
  wire \bit_count_reg[0]_0 ;
  wire \bit_count_reg[0]_1 ;
  wire [0:0]\bit_count_reg[4]_0 ;
  wire p_0_in;
  wire s00_axi_aclk;
  wire [1:0]s_reg;
  wire sdata;

  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \FSM_sequential_state[0]_i_2 
       (.I0(bit_count_reg[4]),
        .I1(bit_count_reg[3]),
        .I2(bit_count_reg[0]),
        .I3(bit_count_reg[1]),
        .I4(bit_count_reg[2]),
        .O(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \bit_count[0]_i_1 
       (.I0(bit_count_reg[0]),
        .I1(\bit_count_reg[0]_0 ),
        .O(\bit_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \bit_count[1]_i_1 
       (.I0(bit_count_reg[1]),
        .I1(bit_count_reg[0]),
        .I2(\bit_count_reg[0]_0 ),
        .O(\bit_count[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT4 #(
    .INIT(16'h006A)) 
    \bit_count[2]_i_1 
       (.I0(bit_count_reg[2]),
        .I1(bit_count_reg[1]),
        .I2(bit_count_reg[0]),
        .I3(\bit_count_reg[0]_0 ),
        .O(\bit_count[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT5 #(
    .INIT(32'h00006AAA)) 
    \bit_count[3]_i_1 
       (.I0(bit_count_reg[3]),
        .I1(bit_count_reg[2]),
        .I2(bit_count_reg[0]),
        .I3(bit_count_reg[1]),
        .I4(\bit_count_reg[0]_0 ),
        .O(\bit_count[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000006AAAAAAA)) 
    \bit_count[4]_i_2 
       (.I0(bit_count_reg[4]),
        .I1(bit_count_reg[3]),
        .I2(bit_count_reg[1]),
        .I3(bit_count_reg[0]),
        .I4(bit_count_reg[2]),
        .I5(\bit_count_reg[0]_0 ),
        .O(\bit_count[4]_i_2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \bit_count_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\bit_count_reg[4]_0 ),
        .CLR(\bit_count_reg[0]_1 ),
        .D(\bit_count[0]_i_1_n_0 ),
        .Q(bit_count_reg[0]));
  FDCE #(
    .INIT(1'b0)) 
    \bit_count_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\bit_count_reg[4]_0 ),
        .CLR(\bit_count_reg[0]_1 ),
        .D(\bit_count[1]_i_1_n_0 ),
        .Q(bit_count_reg[1]));
  FDCE #(
    .INIT(1'b0)) 
    \bit_count_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\bit_count_reg[4]_0 ),
        .CLR(\bit_count_reg[0]_1 ),
        .D(\bit_count[2]_i_1_n_0 ),
        .Q(bit_count_reg[2]));
  FDCE #(
    .INIT(1'b0)) 
    \bit_count_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\bit_count_reg[4]_0 ),
        .CLR(\bit_count_reg[0]_1 ),
        .D(\bit_count[3]_i_1_n_0 ),
        .Q(bit_count_reg[3]));
  FDCE #(
    .INIT(1'b0)) 
    \bit_count_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\bit_count_reg[4]_0 ),
        .CLR(\bit_count_reg[0]_1 ),
        .D(\bit_count[4]_i_2_n_0 ),
        .Q(bit_count_reg[4]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[0] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[0]_1 ),
        .D(sdata),
        .Q(s_reg[0]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[10] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[0]_1 ),
        .D(Q[7]),
        .Q(Q[8]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[11] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[0]_1 ),
        .D(Q[8]),
        .Q(Q[9]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[12] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[0]_1 ),
        .D(Q[9]),
        .Q(Q[10]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[13] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[0]_1 ),
        .D(Q[10]),
        .Q(Q[11]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[1] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[0]_1 ),
        .D(s_reg[0]),
        .Q(s_reg[1]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[2] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[0]_1 ),
        .D(s_reg[1]),
        .Q(Q[0]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[3] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[0]_1 ),
        .D(Q[0]),
        .Q(Q[1]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[4] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[0]_1 ),
        .D(Q[1]),
        .Q(Q[2]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[5] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[0]_1 ),
        .D(Q[2]),
        .Q(Q[3]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[6] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[0]_1 ),
        .D(Q[3]),
        .Q(Q[4]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[7] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[0]_1 ),
        .D(Q[4]),
        .Q(Q[5]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[8] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[0]_1 ),
        .D(Q[5]),
        .Q(Q[6]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[9] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[0]_1 ),
        .D(Q[6]),
        .Q(Q[7]));
endmodule

(* CHECK_LICENSE_TYPE = "design_1_AXI_ADC_Controller_0_2,AXI_ADC_Controller_v1_0,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "AXI_ADC_Controller_v1_0,Vivado 2019.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (sdata,
    sclk,
    cs_n,
    s00_axi_aclk,
    s00_axi_aresetn,
    s00_axi_awaddr,
    s00_axi_awprot,
    s00_axi_awvalid,
    s00_axi_awready,
    s00_axi_wdata,
    s00_axi_wstrb,
    s00_axi_wvalid,
    s00_axi_wready,
    s00_axi_bresp,
    s00_axi_bvalid,
    s00_axi_bready,
    s00_axi_araddr,
    s00_axi_arprot,
    s00_axi_arvalid,
    s00_axi_arready,
    s00_axi_rdata,
    s00_axi_rresp,
    s00_axi_rvalid,
    s00_axi_rready);
  input sdata;
  output sclk;
  output cs_n;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 1e+08, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input s00_axi_aclk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 S00_AXI_RST RST" *) (* x_interface_parameter = "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s00_axi_aresetn;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR" *) (* x_interface_parameter = "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 4, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 1e+08, ID_WIDTH 0, ADDR_WIDTH 4, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 1, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [3:0]s00_axi_awaddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT" *) input [2:0]s00_axi_awprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID" *) input s00_axi_awvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY" *) output s00_axi_awready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WDATA" *) input [31:0]s00_axi_wdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB" *) input [3:0]s00_axi_wstrb;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WVALID" *) input s00_axi_wvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WREADY" *) output s00_axi_wready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI BRESP" *) output [1:0]s00_axi_bresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI BVALID" *) output s00_axi_bvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI BREADY" *) input s00_axi_bready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR" *) input [3:0]s00_axi_araddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT" *) input [2:0]s00_axi_arprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID" *) input s00_axi_arvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY" *) output s00_axi_arready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RDATA" *) output [31:0]s00_axi_rdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RRESP" *) output [1:0]s00_axi_rresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RVALID" *) output s00_axi_rvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *) input s00_axi_rready;

  wire \<const0> ;
  wire cs_n;
  wire s00_axi_aclk;
  wire [3:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [3:0]s00_axi_awaddr;
  wire s00_axi_awready;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire s00_axi_wvalid;
  wire sclk;
  wire sdata;

  assign s00_axi_bresp[1] = \<const0> ;
  assign s00_axi_bresp[0] = \<const0> ;
  assign s00_axi_rresp[1] = \<const0> ;
  assign s00_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0 U0
       (.S_AXI_ARREADY(s00_axi_arready),
        .S_AXI_AWREADY(s00_axi_awready),
        .S_AXI_WREADY(s00_axi_wready),
        .cs_n(cs_n),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr[3:2]),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr[3:2]),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_rvalid(s00_axi_rvalid),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wvalid(s00_axi_wvalid),
        .sclk(sclk),
        .sdata(sdata));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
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

endmodule
`endif
