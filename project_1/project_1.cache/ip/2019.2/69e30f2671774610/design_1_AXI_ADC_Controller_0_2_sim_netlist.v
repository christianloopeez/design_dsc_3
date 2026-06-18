// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Tue Dec 16 20:52:26 2025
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
   (rst,
    Q,
    CS_reg,
    sclk,
    \data_out_reg[11] ,
    s00_axi_aclk,
    s00_axi_aresetn,
    \FSM_sequential_state_reg[0]_0 ,
    sdata);
  output rst;
  output [11:0]Q;
  output CS_reg;
  output sclk;
  output [11:0]\data_out_reg[11] ;
  input s00_axi_aclk;
  input s00_axi_aresetn;
  input [0:0]\FSM_sequential_state_reg[0]_0 ;
  input sdata;

  wire CS_reg;
  wire FSM_ADC_n_1;
  wire FSM_ADC_n_2;
  wire FSM_ADC_n_3;
  wire FSM_ADC_n_5;
  wire FSM_ADC_n_6;
  wire FSM_ADC_n_7;
  wire [0:0]\FSM_sequential_state_reg[0]_0 ;
  wire Inst_MAV_n_2;
  wire [11:0]Q;
  wire ShiftReg_ADC_n_0;
  wire [11:0]\data_out_reg[11] ;
  wire en_prev;
  wire internal_start_reg_n_0;
  wire p_0_in;
  wire rst;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire s_reg;
  wire sample_tick;
  wire sclk;
  wire sdata;
  wire [1:0]state;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_FSM FSM_ADC
       (.CS_reg_0(CS_reg),
        .DRDY_reg_0(FSM_ADC_n_1),
        .DRDY_reg_1(FSM_ADC_n_5),
        .DRDY_reg_2(rst),
        .E(FSM_ADC_n_3),
        .\FSM_sequential_state_reg[0]_0 (FSM_ADC_n_2),
        .\FSM_sequential_state_reg[0]_1 (\FSM_sequential_state_reg[0]_0 ),
        .\FSM_sequential_state_reg[0]_2 (internal_start_reg_n_0),
        .\FSM_sequential_state_reg[1]_0 (FSM_ADC_n_6),
        .\FSM_sequential_state_reg[1]_1 (FSM_ADC_n_7),
        .en_Shift_reg_0(s_reg),
        .en_prev(en_prev),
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
        .CLR(rst),
        .D(FSM_ADC_n_7),
        .Q(state[0]));
  (* FSM_ENCODED_STATES = "s_acquiring:01,s_wait_clear:10,s_idle:00,iSTATE:11" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(rst),
        .D(FSM_ADC_n_6),
        .Q(state[1]));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_MovingAverage Inst_MAV
       (.DI(ShiftReg_ADC_n_0),
        .Q(Q),
        .\data_out_reg[11]_0 (\data_out_reg[11] ),
        .en_prev(en_prev),
        .en_prev_reg_0(FSM_ADC_n_1),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_aresetn_0(rst),
        .\sum_reg_reg[0]_0 (Inst_MAV_n_2),
        .\sum_reg_reg[0]_1 (FSM_ADC_n_5));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Prescaler PSC_ADC
       (.s00_axi_aclk(s00_axi_aclk),
        .sample_tick(sample_tick),
        .sample_tick_reg_0(rst),
        .sclk(sclk));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ShiftRegister ShiftReg_ADC
       (.DI(ShiftReg_ADC_n_0),
        .E(s_reg),
        .Q(Q),
        .\bit_count_reg[0]_0 (CS_reg),
        .\bit_count_reg[4]_0 (rst),
        .\bit_count_reg[4]_1 (FSM_ADC_n_3),
        .p_0_in(p_0_in),
        .s00_axi_aclk(s00_axi_aclk),
        .sdata(sdata),
        .\sum_reg_reg[3] (Inst_MAV_n_2));
  FDCE #(
    .INIT(1'b0)) 
    internal_start_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(rst),
        .D(FSM_ADC_n_2),
        .Q(internal_start_reg_n_0));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0
   (axi_rvalid_reg,
    S_AXI_ARREADY,
    cs_n,
    S_AXI_WREADY,
    S_AXI_AWREADY,
    s00_axi_rdata,
    sclk,
    s00_axi_bvalid,
    s00_axi_aclk,
    s00_axi_arvalid,
    s00_axi_aresetn,
    s00_axi_wdata,
    s00_axi_awaddr,
    s00_axi_araddr,
    sdata,
    s00_axi_awvalid,
    s00_axi_wvalid,
    s00_axi_bready,
    s00_axi_rready);
  output axi_rvalid_reg;
  output S_AXI_ARREADY;
  output cs_n;
  output S_AXI_WREADY;
  output S_AXI_AWREADY;
  output [31:0]s00_axi_rdata;
  output sclk;
  output s00_axi_bvalid;
  input s00_axi_aclk;
  input s00_axi_arvalid;
  input s00_axi_aresetn;
  input [31:0]s00_axi_wdata;
  input [1:0]s00_axi_awaddr;
  input [1:0]s00_axi_araddr;
  input sdata;
  input s00_axi_awvalid;
  input s00_axi_wvalid;
  input s00_axi_bready;
  input s00_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire axi_rvalid_reg;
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
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wvalid;
  wire sclk;
  wire sdata;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0_S00_AXI AXI_ADC_Controller_v1_0_S00_AXI_inst
       (.S_AXI_ARREADY(S_AXI_ARREADY),
        .S_AXI_AWREADY(S_AXI_AWREADY),
        .S_AXI_WREADY(S_AXI_WREADY),
        .axi_rvalid_reg_0(axi_rvalid_reg),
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
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wvalid(s00_axi_wvalid),
        .sclk(sclk),
        .sdata(sdata));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0_S00_AXI
   (axi_rvalid_reg_0,
    S_AXI_ARREADY,
    cs_n,
    S_AXI_WREADY,
    S_AXI_AWREADY,
    s00_axi_rdata,
    sclk,
    s00_axi_bvalid,
    s00_axi_aclk,
    s00_axi_arvalid,
    s00_axi_aresetn,
    s00_axi_wdata,
    s00_axi_awaddr,
    s00_axi_araddr,
    sdata,
    s00_axi_awvalid,
    s00_axi_wvalid,
    s00_axi_bready,
    s00_axi_rready);
  output axi_rvalid_reg_0;
  output S_AXI_ARREADY;
  output cs_n;
  output S_AXI_WREADY;
  output S_AXI_AWREADY;
  output [31:0]s00_axi_rdata;
  output sclk;
  output s00_axi_bvalid;
  input s00_axi_aclk;
  input s00_axi_arvalid;
  input s00_axi_aresetn;
  input [31:0]s00_axi_wdata;
  input [1:0]s00_axi_awaddr;
  input [1:0]s00_axi_araddr;
  input sdata;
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
  wire \axi_rdata[0]_i_1_n_0 ;
  wire \axi_rdata[10]_i_1_n_0 ;
  wire \axi_rdata[11]_i_1_n_0 ;
  wire \axi_rdata[1]_i_1_n_0 ;
  wire \axi_rdata[2]_i_1_n_0 ;
  wire \axi_rdata[31]_i_1_n_0 ;
  wire \axi_rdata[3]_i_1_n_0 ;
  wire \axi_rdata[4]_i_1_n_0 ;
  wire \axi_rdata[5]_i_1_n_0 ;
  wire \axi_rdata[6]_i_1_n_0 ;
  wire \axi_rdata[7]_i_1_n_0 ;
  wire \axi_rdata[8]_i_1_n_0 ;
  wire \axi_rdata[9]_i_1_n_0 ;
  wire axi_rvalid_i_1_n_0;
  wire axi_rvalid_reg_0;
  wire axi_wready0;
  wire cs_n;
  wire [11:0]data_out;
  wire [1:0]p_0_in;
  wire [11:0]p_2_in;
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
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wvalid;
  wire sclk;
  wire sdata;
  wire [31:1]slv_reg0;
  wire slv_reg0_0;
  wire \slv_reg0_reg_n_0_[0] ;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ADC_Controller Inst_ADC
       (.CS_reg(cs_n),
        .\FSM_sequential_state_reg[0]_0 (\slv_reg0_reg_n_0_[0] ),
        .Q(p_2_in),
        .\data_out_reg[11] (data_out),
        .rst(rst),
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
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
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
        .I3(p_0_in[0]),
        .O(\axi_awaddr[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \axi_awaddr[3]_i_1 
       (.I0(s00_axi_awaddr[1]),
        .I1(s00_axi_aresetn),
        .I2(axi_awready0),
        .I3(p_0_in[1]),
        .O(\axi_awaddr[3]_i_1_n_0 ));
  FDRE \axi_awaddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[2]_i_1_n_0 ),
        .Q(p_0_in[0]),
        .R(1'b0));
  FDRE \axi_awaddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[3]_i_1_n_0 ),
        .Q(p_0_in[1]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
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
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[0]_i_1 
       (.I0(p_2_in[0]),
        .I1(axi_araddr[2]),
        .I2(data_out[0]),
        .I3(axi_araddr[3]),
        .I4(\slv_reg0_reg_n_0_[0] ),
        .O(\axi_rdata[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[10]_i_1 
       (.I0(p_2_in[10]),
        .I1(axi_araddr[2]),
        .I2(data_out[10]),
        .I3(axi_araddr[3]),
        .I4(slv_reg0[10]),
        .O(\axi_rdata[10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[11]_i_1 
       (.I0(p_2_in[11]),
        .I1(axi_araddr[2]),
        .I2(data_out[11]),
        .I3(axi_araddr[3]),
        .I4(slv_reg0[11]),
        .O(\axi_rdata[11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[1]_i_1 
       (.I0(p_2_in[1]),
        .I1(axi_araddr[2]),
        .I2(data_out[1]),
        .I3(axi_araddr[3]),
        .I4(slv_reg0[1]),
        .O(\axi_rdata[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[2]_i_1 
       (.I0(p_2_in[2]),
        .I1(axi_araddr[2]),
        .I2(data_out[2]),
        .I3(axi_araddr[3]),
        .I4(slv_reg0[2]),
        .O(\axi_rdata[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2000200020000000)) 
    \axi_rdata[31]_i_1 
       (.I0(s00_axi_arvalid),
        .I1(axi_rvalid_reg_0),
        .I2(S_AXI_ARREADY),
        .I3(s00_axi_aresetn),
        .I4(axi_araddr[2]),
        .I5(axi_araddr[3]),
        .O(\axi_rdata[31]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0800)) 
    \axi_rdata[31]_i_2 
       (.I0(s00_axi_aresetn),
        .I1(S_AXI_ARREADY),
        .I2(axi_rvalid_reg_0),
        .I3(s00_axi_arvalid),
        .O(axi_rdata));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[3]_i_1 
       (.I0(p_2_in[3]),
        .I1(axi_araddr[2]),
        .I2(data_out[3]),
        .I3(axi_araddr[3]),
        .I4(slv_reg0[3]),
        .O(\axi_rdata[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[4]_i_1 
       (.I0(p_2_in[4]),
        .I1(axi_araddr[2]),
        .I2(data_out[4]),
        .I3(axi_araddr[3]),
        .I4(slv_reg0[4]),
        .O(\axi_rdata[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[5]_i_1 
       (.I0(p_2_in[5]),
        .I1(axi_araddr[2]),
        .I2(data_out[5]),
        .I3(axi_araddr[3]),
        .I4(slv_reg0[5]),
        .O(\axi_rdata[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[6]_i_1 
       (.I0(p_2_in[6]),
        .I1(axi_araddr[2]),
        .I2(data_out[6]),
        .I3(axi_araddr[3]),
        .I4(slv_reg0[6]),
        .O(\axi_rdata[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[7]_i_1 
       (.I0(p_2_in[7]),
        .I1(axi_araddr[2]),
        .I2(data_out[7]),
        .I3(axi_araddr[3]),
        .I4(slv_reg0[7]),
        .O(\axi_rdata[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[8]_i_1 
       (.I0(p_2_in[8]),
        .I1(axi_araddr[2]),
        .I2(data_out[8]),
        .I3(axi_araddr[3]),
        .I4(slv_reg0[8]),
        .O(\axi_rdata[8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[9]_i_1 
       (.I0(p_2_in[9]),
        .I1(axi_araddr[2]),
        .I2(data_out[9]),
        .I3(axi_araddr[3]),
        .I4(slv_reg0[9]),
        .O(\axi_rdata[9]_i_1_n_0 ));
  FDRE \axi_rdata_reg[0] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(\axi_rdata[0]_i_1_n_0 ),
        .Q(s00_axi_rdata[0]),
        .R(1'b0));
  FDRE \axi_rdata_reg[10] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(\axi_rdata[10]_i_1_n_0 ),
        .Q(s00_axi_rdata[10]),
        .R(1'b0));
  FDRE \axi_rdata_reg[11] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(\axi_rdata[11]_i_1_n_0 ),
        .Q(s00_axi_rdata[11]),
        .R(1'b0));
  FDRE \axi_rdata_reg[12] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[12]),
        .Q(s00_axi_rdata[12]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[13] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[13]),
        .Q(s00_axi_rdata[13]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[14] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[14]),
        .Q(s00_axi_rdata[14]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[15] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[15]),
        .Q(s00_axi_rdata[15]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[16] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[16]),
        .Q(s00_axi_rdata[16]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[17] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[17]),
        .Q(s00_axi_rdata[17]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[18] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[18]),
        .Q(s00_axi_rdata[18]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[19] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[19]),
        .Q(s00_axi_rdata[19]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[1] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(\axi_rdata[1]_i_1_n_0 ),
        .Q(s00_axi_rdata[1]),
        .R(1'b0));
  FDRE \axi_rdata_reg[20] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[20]),
        .Q(s00_axi_rdata[20]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[21] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[21]),
        .Q(s00_axi_rdata[21]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[22] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[22]),
        .Q(s00_axi_rdata[22]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[23] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[23]),
        .Q(s00_axi_rdata[23]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[24] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[24]),
        .Q(s00_axi_rdata[24]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[25] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[25]),
        .Q(s00_axi_rdata[25]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[26] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[26]),
        .Q(s00_axi_rdata[26]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[27] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[27]),
        .Q(s00_axi_rdata[27]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[28] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[28]),
        .Q(s00_axi_rdata[28]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[29] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[29]),
        .Q(s00_axi_rdata[29]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[2] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(\axi_rdata[2]_i_1_n_0 ),
        .Q(s00_axi_rdata[2]),
        .R(1'b0));
  FDRE \axi_rdata_reg[30] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[30]),
        .Q(s00_axi_rdata[30]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[31] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(slv_reg0[31]),
        .Q(s00_axi_rdata[31]),
        .R(\axi_rdata[31]_i_1_n_0 ));
  FDRE \axi_rdata_reg[3] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(\axi_rdata[3]_i_1_n_0 ),
        .Q(s00_axi_rdata[3]),
        .R(1'b0));
  FDRE \axi_rdata_reg[4] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(\axi_rdata[4]_i_1_n_0 ),
        .Q(s00_axi_rdata[4]),
        .R(1'b0));
  FDRE \axi_rdata_reg[5] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(\axi_rdata[5]_i_1_n_0 ),
        .Q(s00_axi_rdata[5]),
        .R(1'b0));
  FDRE \axi_rdata_reg[6] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(\axi_rdata[6]_i_1_n_0 ),
        .Q(s00_axi_rdata[6]),
        .R(1'b0));
  FDRE \axi_rdata_reg[7] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(\axi_rdata[7]_i_1_n_0 ),
        .Q(s00_axi_rdata[7]),
        .R(1'b0));
  FDRE \axi_rdata_reg[8] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(\axi_rdata[8]_i_1_n_0 ),
        .Q(s00_axi_rdata[8]),
        .R(1'b0));
  FDRE \axi_rdata_reg[9] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(\axi_rdata[9]_i_1_n_0 ),
        .Q(s00_axi_rdata[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h08F8)) 
    axi_rvalid_i_1
       (.I0(S_AXI_ARREADY),
        .I1(s00_axi_arvalid),
        .I2(axi_rvalid_reg_0),
        .I3(s00_axi_rready),
        .O(axi_rvalid_i_1_n_0));
  FDRE axi_rvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(axi_rvalid_reg_0),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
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
        .I3(p_0_in[1]),
        .I4(p_0_in[0]),
        .I5(s00_axi_awvalid),
        .O(slv_reg0_0));
  FDRE \slv_reg0_reg[0] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[0]),
        .Q(\slv_reg0_reg_n_0_[0] ),
        .R(rst));
  FDRE \slv_reg0_reg[10] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[10]),
        .Q(slv_reg0[10]),
        .R(rst));
  FDRE \slv_reg0_reg[11] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[11]),
        .Q(slv_reg0[11]),
        .R(rst));
  FDRE \slv_reg0_reg[12] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[12]),
        .Q(slv_reg0[12]),
        .R(rst));
  FDRE \slv_reg0_reg[13] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[13]),
        .Q(slv_reg0[13]),
        .R(rst));
  FDRE \slv_reg0_reg[14] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[14]),
        .Q(slv_reg0[14]),
        .R(rst));
  FDRE \slv_reg0_reg[15] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[15]),
        .Q(slv_reg0[15]),
        .R(rst));
  FDRE \slv_reg0_reg[16] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[16]),
        .Q(slv_reg0[16]),
        .R(rst));
  FDRE \slv_reg0_reg[17] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[17]),
        .Q(slv_reg0[17]),
        .R(rst));
  FDRE \slv_reg0_reg[18] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[18]),
        .Q(slv_reg0[18]),
        .R(rst));
  FDRE \slv_reg0_reg[19] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[19]),
        .Q(slv_reg0[19]),
        .R(rst));
  FDRE \slv_reg0_reg[1] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[1]),
        .Q(slv_reg0[1]),
        .R(rst));
  FDRE \slv_reg0_reg[20] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[20]),
        .Q(slv_reg0[20]),
        .R(rst));
  FDRE \slv_reg0_reg[21] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[21]),
        .Q(slv_reg0[21]),
        .R(rst));
  FDRE \slv_reg0_reg[22] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[22]),
        .Q(slv_reg0[22]),
        .R(rst));
  FDRE \slv_reg0_reg[23] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[23]),
        .Q(slv_reg0[23]),
        .R(rst));
  FDRE \slv_reg0_reg[24] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[24]),
        .Q(slv_reg0[24]),
        .R(rst));
  FDRE \slv_reg0_reg[25] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[25]),
        .Q(slv_reg0[25]),
        .R(rst));
  FDRE \slv_reg0_reg[26] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[26]),
        .Q(slv_reg0[26]),
        .R(rst));
  FDRE \slv_reg0_reg[27] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[27]),
        .Q(slv_reg0[27]),
        .R(rst));
  FDRE \slv_reg0_reg[28] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[28]),
        .Q(slv_reg0[28]),
        .R(rst));
  FDRE \slv_reg0_reg[29] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[29]),
        .Q(slv_reg0[29]),
        .R(rst));
  FDRE \slv_reg0_reg[2] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[2]),
        .Q(slv_reg0[2]),
        .R(rst));
  FDRE \slv_reg0_reg[30] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[30]),
        .Q(slv_reg0[30]),
        .R(rst));
  FDRE \slv_reg0_reg[31] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[31]),
        .Q(slv_reg0[31]),
        .R(rst));
  FDRE \slv_reg0_reg[3] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[3]),
        .Q(slv_reg0[3]),
        .R(rst));
  FDRE \slv_reg0_reg[4] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[4]),
        .Q(slv_reg0[4]),
        .R(rst));
  FDRE \slv_reg0_reg[5] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[5]),
        .Q(slv_reg0[5]),
        .R(rst));
  FDRE \slv_reg0_reg[6] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[6]),
        .Q(slv_reg0[6]),
        .R(rst));
  FDRE \slv_reg0_reg[7] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[7]),
        .Q(slv_reg0[7]),
        .R(rst));
  FDRE \slv_reg0_reg[8] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
        .D(s00_axi_wdata[8]),
        .Q(slv_reg0[8]),
        .R(rst));
  FDRE \slv_reg0_reg[9] 
       (.C(s00_axi_aclk),
        .CE(slv_reg0_0),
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
    DRDY_reg_1,
    \FSM_sequential_state_reg[1]_0 ,
    \FSM_sequential_state_reg[1]_1 ,
    s00_axi_aclk,
    DRDY_reg_2,
    state,
    sample_tick,
    en_prev,
    \FSM_sequential_state_reg[0]_1 ,
    p_0_in,
    \FSM_sequential_state_reg[0]_2 );
  output CS_reg_0;
  output DRDY_reg_0;
  output \FSM_sequential_state_reg[0]_0 ;
  output [0:0]E;
  output [0:0]en_Shift_reg_0;
  output DRDY_reg_1;
  output \FSM_sequential_state_reg[1]_0 ;
  output \FSM_sequential_state_reg[1]_1 ;
  input s00_axi_aclk;
  input DRDY_reg_2;
  input [1:0]state;
  input sample_tick;
  input en_prev;
  input [0:0]\FSM_sequential_state_reg[0]_1 ;
  input p_0_in;
  input \FSM_sequential_state_reg[0]_2 ;

  wire CS_i_1_n_0;
  wire CS_reg_0;
  wire DRDY_i_1_n_0;
  wire DRDY_reg_0;
  wire DRDY_reg_1;
  wire DRDY_reg_2;
  wire [0:0]E;
  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state_reg[0]_0 ;
  wire [0:0]\FSM_sequential_state_reg[0]_1 ;
  wire \FSM_sequential_state_reg[0]_2 ;
  wire \FSM_sequential_state_reg[1]_0 ;
  wire \FSM_sequential_state_reg[1]_1 ;
  wire en_Shift;
  wire en_Shift_i_1_n_0;
  wire [0:0]en_Shift_reg_0;
  wire en_prev;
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
        .PRE(DRDY_reg_2),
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
        .CLR(DRDY_reg_2),
        .D(DRDY_i_1_n_0),
        .Q(DRDY_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00B83330)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(p_0_in),
        .I1(state__0[1]),
        .I2(\FSM_sequential_state_reg[0]_2 ),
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
        .I3(\FSM_sequential_state_reg[0]_1 ),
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
        .I3(\FSM_sequential_state_reg[0]_1 ),
        .O(\FSM_sequential_state_reg[1]_0 ));
  (* FSM_ENCODED_STATES = "start_conv:01,shifting:10,idle:00,done:11" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(DRDY_reg_2),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state__0[0]));
  (* FSM_ENCODED_STATES = "start_conv:01,shifting:10,idle:00,done:11" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(DRDY_reg_2),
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
        .CLR(DRDY_reg_2),
        .D(en_Shift_i_1_n_0),
        .Q(en_Shift));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[15]_i_1 
       (.I0(DRDY_reg_0),
        .I1(en_prev),
        .O(DRDY_reg_1));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_MovingAverage
   (s00_axi_aresetn_0,
    en_prev,
    \sum_reg_reg[0]_0 ,
    \data_out_reg[11]_0 ,
    \sum_reg_reg[0]_1 ,
    s00_axi_aclk,
    Q,
    en_prev_reg_0,
    DI,
    s00_axi_aresetn);
  output s00_axi_aresetn_0;
  output en_prev;
  output [0:0]\sum_reg_reg[0]_0 ;
  output [11:0]\data_out_reg[11]_0 ;
  input \sum_reg_reg[0]_1 ;
  input s00_axi_aclk;
  input [11:0]Q;
  input en_prev_reg_0;
  input [0:0]DI;
  input s00_axi_aresetn;

  wire [0:0]DI;
  wire [11:0]Q;
  wire [11:0]\data_out_reg[11]_0 ;
  wire en_prev;
  wire en_prev_reg_0;
  wire [11:0]p_1_in;
  wire \pipe_regs_reg[13][0]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ;
  wire \pipe_regs_reg[13][10]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ;
  wire \pipe_regs_reg[13][11]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ;
  wire \pipe_regs_reg[13][1]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ;
  wire \pipe_regs_reg[13][2]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ;
  wire \pipe_regs_reg[13][3]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ;
  wire \pipe_regs_reg[13][4]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ;
  wire \pipe_regs_reg[13][5]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ;
  wire \pipe_regs_reg[13][6]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ;
  wire \pipe_regs_reg[13][7]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ;
  wire \pipe_regs_reg[13][8]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ;
  wire \pipe_regs_reg[13][9]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ;
  wire \pipe_regs_reg[14][0]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ;
  wire \pipe_regs_reg[14][10]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ;
  wire \pipe_regs_reg[14][11]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ;
  wire \pipe_regs_reg[14][1]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ;
  wire \pipe_regs_reg[14][2]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ;
  wire \pipe_regs_reg[14][3]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ;
  wire \pipe_regs_reg[14][4]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ;
  wire \pipe_regs_reg[14][5]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ;
  wire \pipe_regs_reg[14][6]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ;
  wire \pipe_regs_reg[14][7]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ;
  wire \pipe_regs_reg[14][8]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ;
  wire \pipe_regs_reg[14][9]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ;
  wire [11:0]\pipe_regs_reg[15] ;
  wire pipe_regs_reg_c_0_n_0;
  wire pipe_regs_reg_c_10_n_0;
  wire pipe_regs_reg_c_11_n_0;
  wire pipe_regs_reg_c_12_n_0;
  wire pipe_regs_reg_c_13_n_0;
  wire pipe_regs_reg_c_1_n_0;
  wire pipe_regs_reg_c_2_n_0;
  wire pipe_regs_reg_c_3_n_0;
  wire pipe_regs_reg_c_4_n_0;
  wire pipe_regs_reg_c_5_n_0;
  wire pipe_regs_reg_c_6_n_0;
  wire pipe_regs_reg_c_7_n_0;
  wire pipe_regs_reg_c_8_n_0;
  wire pipe_regs_reg_c_9_n_0;
  wire pipe_regs_reg_c_n_0;
  wire pipe_regs_reg_gate__0_n_0;
  wire pipe_regs_reg_gate__10_n_0;
  wire pipe_regs_reg_gate__1_n_0;
  wire pipe_regs_reg_gate__2_n_0;
  wire pipe_regs_reg_gate__3_n_0;
  wire pipe_regs_reg_gate__4_n_0;
  wire pipe_regs_reg_gate__5_n_0;
  wire pipe_regs_reg_gate__6_n_0;
  wire pipe_regs_reg_gate__7_n_0;
  wire pipe_regs_reg_gate__8_n_0;
  wire pipe_regs_reg_gate__9_n_0;
  wire pipe_regs_reg_gate_n_0;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire s00_axi_aresetn_0;
  wire sum_reg0_carry__0_i_1_n_0;
  wire sum_reg0_carry__0_i_2_n_0;
  wire sum_reg0_carry__0_i_3_n_0;
  wire sum_reg0_carry__0_i_4_n_0;
  wire sum_reg0_carry__0_i_5_n_0;
  wire sum_reg0_carry__0_i_6_n_0;
  wire sum_reg0_carry__0_i_7_n_0;
  wire sum_reg0_carry__0_i_8_n_0;
  wire sum_reg0_carry__0_n_0;
  wire sum_reg0_carry__0_n_1;
  wire sum_reg0_carry__0_n_2;
  wire sum_reg0_carry__0_n_3;
  wire sum_reg0_carry__0_n_4;
  wire sum_reg0_carry__0_n_5;
  wire sum_reg0_carry__0_n_6;
  wire sum_reg0_carry__0_n_7;
  wire sum_reg0_carry__1_i_1_n_0;
  wire sum_reg0_carry__1_i_2_n_0;
  wire sum_reg0_carry__1_i_3_n_0;
  wire sum_reg0_carry__1_i_4_n_0;
  wire sum_reg0_carry__1_i_5_n_0;
  wire sum_reg0_carry__1_i_6_n_0;
  wire sum_reg0_carry__1_i_7_n_0;
  wire sum_reg0_carry__1_i_8_n_0;
  wire sum_reg0_carry__1_n_0;
  wire sum_reg0_carry__1_n_1;
  wire sum_reg0_carry__1_n_2;
  wire sum_reg0_carry__1_n_3;
  wire sum_reg0_carry__1_n_4;
  wire sum_reg0_carry__1_n_5;
  wire sum_reg0_carry__1_n_6;
  wire sum_reg0_carry__1_n_7;
  wire sum_reg0_carry__2_i_1_n_0;
  wire sum_reg0_carry__2_i_2_n_0;
  wire sum_reg0_carry__2_i_3_n_0;
  wire sum_reg0_carry__2_i_4_n_0;
  wire sum_reg0_carry__2_i_5_n_0;
  wire sum_reg0_carry__2_n_1;
  wire sum_reg0_carry__2_n_2;
  wire sum_reg0_carry__2_n_3;
  wire sum_reg0_carry__2_n_4;
  wire sum_reg0_carry__2_n_5;
  wire sum_reg0_carry__2_n_6;
  wire sum_reg0_carry__2_n_7;
  wire sum_reg0_carry_i_1_n_0;
  wire sum_reg0_carry_i_2_n_0;
  wire sum_reg0_carry_i_4_n_0;
  wire sum_reg0_carry_i_5_n_0;
  wire sum_reg0_carry_i_6_n_0;
  wire sum_reg0_carry_i_7_n_0;
  wire sum_reg0_carry_i_8_n_0;
  wire sum_reg0_carry_n_0;
  wire sum_reg0_carry_n_1;
  wire sum_reg0_carry_n_2;
  wire sum_reg0_carry_n_3;
  wire sum_reg0_carry_n_4;
  wire sum_reg0_carry_n_5;
  wire sum_reg0_carry_n_6;
  wire sum_reg0_carry_n_7;
  wire [0:0]\sum_reg_reg[0]_0 ;
  wire \sum_reg_reg[0]_1 ;
  wire \sum_reg_reg_n_0_[1] ;
  wire \sum_reg_reg_n_0_[2] ;
  wire \sum_reg_reg_n_0_[3] ;
  wire [3:3]NLW_sum_reg0_carry__2_CO_UNCONNECTED;

  LUT1 #(
    .INIT(2'h1)) 
    clk_reg_i_2
       (.I0(s00_axi_aresetn),
        .O(s00_axi_aresetn_0));
  FDCE \data_out_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(p_1_in[0]),
        .Q(\data_out_reg[11]_0 [0]));
  FDCE \data_out_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(p_1_in[10]),
        .Q(\data_out_reg[11]_0 [10]));
  FDCE \data_out_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(p_1_in[11]),
        .Q(\data_out_reg[11]_0 [11]));
  FDCE \data_out_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(p_1_in[1]),
        .Q(\data_out_reg[11]_0 [1]));
  FDCE \data_out_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(p_1_in[2]),
        .Q(\data_out_reg[11]_0 [2]));
  FDCE \data_out_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(p_1_in[3]),
        .Q(\data_out_reg[11]_0 [3]));
  FDCE \data_out_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(p_1_in[4]),
        .Q(\data_out_reg[11]_0 [4]));
  FDCE \data_out_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(p_1_in[5]),
        .Q(\data_out_reg[11]_0 [5]));
  FDCE \data_out_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(p_1_in[6]),
        .Q(\data_out_reg[11]_0 [6]));
  FDCE \data_out_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(p_1_in[7]),
        .Q(\data_out_reg[11]_0 [7]));
  FDCE \data_out_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(p_1_in[8]),
        .Q(\data_out_reg[11]_0 [8]));
  FDCE \data_out_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(p_1_in[9]),
        .Q(\data_out_reg[11]_0 [9]));
  FDCE #(
    .INIT(1'b0)) 
    en_prev_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(s00_axi_aresetn_0),
        .D(en_prev_reg_0),
        .Q(en_prev));
  (* srl_bus_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13] " *) 
  (* srl_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13][0]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \pipe_regs_reg[13][0]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(\sum_reg_reg[0]_1 ),
        .CLK(s00_axi_aclk),
        .D(Q[0]),
        .Q(\pipe_regs_reg[13][0]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ));
  (* srl_bus_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13] " *) 
  (* srl_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13][10]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \pipe_regs_reg[13][10]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(\sum_reg_reg[0]_1 ),
        .CLK(s00_axi_aclk),
        .D(Q[10]),
        .Q(\pipe_regs_reg[13][10]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ));
  (* srl_bus_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13] " *) 
  (* srl_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13][11]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \pipe_regs_reg[13][11]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(\sum_reg_reg[0]_1 ),
        .CLK(s00_axi_aclk),
        .D(Q[11]),
        .Q(\pipe_regs_reg[13][11]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ));
  (* srl_bus_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13] " *) 
  (* srl_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13][1]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \pipe_regs_reg[13][1]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(\sum_reg_reg[0]_1 ),
        .CLK(s00_axi_aclk),
        .D(Q[1]),
        .Q(\pipe_regs_reg[13][1]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ));
  (* srl_bus_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13] " *) 
  (* srl_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13][2]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \pipe_regs_reg[13][2]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(\sum_reg_reg[0]_1 ),
        .CLK(s00_axi_aclk),
        .D(Q[2]),
        .Q(\pipe_regs_reg[13][2]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ));
  (* srl_bus_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13] " *) 
  (* srl_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13][3]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \pipe_regs_reg[13][3]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(\sum_reg_reg[0]_1 ),
        .CLK(s00_axi_aclk),
        .D(Q[3]),
        .Q(\pipe_regs_reg[13][3]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ));
  (* srl_bus_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13] " *) 
  (* srl_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13][4]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \pipe_regs_reg[13][4]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(\sum_reg_reg[0]_1 ),
        .CLK(s00_axi_aclk),
        .D(Q[4]),
        .Q(\pipe_regs_reg[13][4]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ));
  (* srl_bus_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13] " *) 
  (* srl_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13][5]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \pipe_regs_reg[13][5]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(\sum_reg_reg[0]_1 ),
        .CLK(s00_axi_aclk),
        .D(Q[5]),
        .Q(\pipe_regs_reg[13][5]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ));
  (* srl_bus_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13] " *) 
  (* srl_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13][6]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \pipe_regs_reg[13][6]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(\sum_reg_reg[0]_1 ),
        .CLK(s00_axi_aclk),
        .D(Q[6]),
        .Q(\pipe_regs_reg[13][6]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ));
  (* srl_bus_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13] " *) 
  (* srl_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13][7]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \pipe_regs_reg[13][7]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(\sum_reg_reg[0]_1 ),
        .CLK(s00_axi_aclk),
        .D(Q[7]),
        .Q(\pipe_regs_reg[13][7]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ));
  (* srl_bus_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13] " *) 
  (* srl_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13][8]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \pipe_regs_reg[13][8]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(\sum_reg_reg[0]_1 ),
        .CLK(s00_axi_aclk),
        .D(Q[8]),
        .Q(\pipe_regs_reg[13][8]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ));
  (* srl_bus_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13] " *) 
  (* srl_name = "\U0/AXI_ADC_Controller_v1_0_S00_AXI_inst/Inst_ADC/Inst_MAV/pipe_regs_reg[13][9]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \pipe_regs_reg[13][9]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b1),
        .CE(\sum_reg_reg[0]_1 ),
        .CLK(s00_axi_aclk),
        .D(Q[9]),
        .Q(\pipe_regs_reg[13][9]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ));
  FDRE \pipe_regs_reg[14][0]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .D(\pipe_regs_reg[13][0]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ),
        .Q(\pipe_regs_reg[14][0]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .R(1'b0));
  FDRE \pipe_regs_reg[14][10]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .D(\pipe_regs_reg[13][10]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ),
        .Q(\pipe_regs_reg[14][10]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .R(1'b0));
  FDRE \pipe_regs_reg[14][11]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .D(\pipe_regs_reg[13][11]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ),
        .Q(\pipe_regs_reg[14][11]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .R(1'b0));
  FDRE \pipe_regs_reg[14][1]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .D(\pipe_regs_reg[13][1]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ),
        .Q(\pipe_regs_reg[14][1]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .R(1'b0));
  FDRE \pipe_regs_reg[14][2]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .D(\pipe_regs_reg[13][2]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ),
        .Q(\pipe_regs_reg[14][2]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .R(1'b0));
  FDRE \pipe_regs_reg[14][3]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .D(\pipe_regs_reg[13][3]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ),
        .Q(\pipe_regs_reg[14][3]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .R(1'b0));
  FDRE \pipe_regs_reg[14][4]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .D(\pipe_regs_reg[13][4]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ),
        .Q(\pipe_regs_reg[14][4]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .R(1'b0));
  FDRE \pipe_regs_reg[14][5]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .D(\pipe_regs_reg[13][5]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ),
        .Q(\pipe_regs_reg[14][5]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .R(1'b0));
  FDRE \pipe_regs_reg[14][6]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .D(\pipe_regs_reg[13][6]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ),
        .Q(\pipe_regs_reg[14][6]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .R(1'b0));
  FDRE \pipe_regs_reg[14][7]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .D(\pipe_regs_reg[13][7]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ),
        .Q(\pipe_regs_reg[14][7]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .R(1'b0));
  FDRE \pipe_regs_reg[14][8]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .D(\pipe_regs_reg[13][8]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ),
        .Q(\pipe_regs_reg[14][8]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .R(1'b0));
  FDRE \pipe_regs_reg[14][9]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .D(\pipe_regs_reg[13][9]_srl14_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_12_n_0 ),
        .Q(\pipe_regs_reg[14][9]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .R(1'b0));
  FDCE \pipe_regs_reg[15][0] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_gate__10_n_0),
        .Q(\pipe_regs_reg[15] [0]));
  FDCE \pipe_regs_reg[15][10] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_gate__0_n_0),
        .Q(\pipe_regs_reg[15] [10]));
  FDCE \pipe_regs_reg[15][11] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_gate_n_0),
        .Q(\pipe_regs_reg[15] [11]));
  FDCE \pipe_regs_reg[15][1] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_gate__9_n_0),
        .Q(\pipe_regs_reg[15] [1]));
  FDCE \pipe_regs_reg[15][2] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_gate__8_n_0),
        .Q(\pipe_regs_reg[15] [2]));
  FDCE \pipe_regs_reg[15][3] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_gate__7_n_0),
        .Q(\pipe_regs_reg[15] [3]));
  FDCE \pipe_regs_reg[15][4] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_gate__6_n_0),
        .Q(\pipe_regs_reg[15] [4]));
  FDCE \pipe_regs_reg[15][5] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_gate__5_n_0),
        .Q(\pipe_regs_reg[15] [5]));
  FDCE \pipe_regs_reg[15][6] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_gate__4_n_0),
        .Q(\pipe_regs_reg[15] [6]));
  FDCE \pipe_regs_reg[15][7] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_gate__3_n_0),
        .Q(\pipe_regs_reg[15] [7]));
  FDCE \pipe_regs_reg[15][8] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_gate__2_n_0),
        .Q(\pipe_regs_reg[15] [8]));
  FDCE \pipe_regs_reg[15][9] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_gate__1_n_0),
        .Q(\pipe_regs_reg[15] [9]));
  FDCE pipe_regs_reg_c
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(1'b1),
        .Q(pipe_regs_reg_c_n_0));
  FDCE pipe_regs_reg_c_0
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_c_n_0),
        .Q(pipe_regs_reg_c_0_n_0));
  FDCE pipe_regs_reg_c_1
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_c_0_n_0),
        .Q(pipe_regs_reg_c_1_n_0));
  FDCE pipe_regs_reg_c_10
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_c_9_n_0),
        .Q(pipe_regs_reg_c_10_n_0));
  FDCE pipe_regs_reg_c_11
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_c_10_n_0),
        .Q(pipe_regs_reg_c_11_n_0));
  FDCE pipe_regs_reg_c_12
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_c_11_n_0),
        .Q(pipe_regs_reg_c_12_n_0));
  FDCE pipe_regs_reg_c_13
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_c_12_n_0),
        .Q(pipe_regs_reg_c_13_n_0));
  FDCE pipe_regs_reg_c_2
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_c_1_n_0),
        .Q(pipe_regs_reg_c_2_n_0));
  FDCE pipe_regs_reg_c_3
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_c_2_n_0),
        .Q(pipe_regs_reg_c_3_n_0));
  FDCE pipe_regs_reg_c_4
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_c_3_n_0),
        .Q(pipe_regs_reg_c_4_n_0));
  FDCE pipe_regs_reg_c_5
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_c_4_n_0),
        .Q(pipe_regs_reg_c_5_n_0));
  FDCE pipe_regs_reg_c_6
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_c_5_n_0),
        .Q(pipe_regs_reg_c_6_n_0));
  FDCE pipe_regs_reg_c_7
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_c_6_n_0),
        .Q(pipe_regs_reg_c_7_n_0));
  FDCE pipe_regs_reg_c_8
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_c_7_n_0),
        .Q(pipe_regs_reg_c_8_n_0));
  FDCE pipe_regs_reg_c_9
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(pipe_regs_reg_c_8_n_0),
        .Q(pipe_regs_reg_c_9_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h8)) 
    pipe_regs_reg_gate
       (.I0(\pipe_regs_reg[14][11]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .I1(pipe_regs_reg_c_13_n_0),
        .O(pipe_regs_reg_gate_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h8)) 
    pipe_regs_reg_gate__0
       (.I0(\pipe_regs_reg[14][10]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .I1(pipe_regs_reg_c_13_n_0),
        .O(pipe_regs_reg_gate__0_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h8)) 
    pipe_regs_reg_gate__1
       (.I0(\pipe_regs_reg[14][9]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .I1(pipe_regs_reg_c_13_n_0),
        .O(pipe_regs_reg_gate__1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    pipe_regs_reg_gate__10
       (.I0(\pipe_regs_reg[14][0]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .I1(pipe_regs_reg_c_13_n_0),
        .O(pipe_regs_reg_gate__10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h8)) 
    pipe_regs_reg_gate__2
       (.I0(\pipe_regs_reg[14][8]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .I1(pipe_regs_reg_c_13_n_0),
        .O(pipe_regs_reg_gate__2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    pipe_regs_reg_gate__3
       (.I0(\pipe_regs_reg[14][7]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .I1(pipe_regs_reg_c_13_n_0),
        .O(pipe_regs_reg_gate__3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    pipe_regs_reg_gate__4
       (.I0(\pipe_regs_reg[14][6]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .I1(pipe_regs_reg_c_13_n_0),
        .O(pipe_regs_reg_gate__4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    pipe_regs_reg_gate__5
       (.I0(\pipe_regs_reg[14][5]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .I1(pipe_regs_reg_c_13_n_0),
        .O(pipe_regs_reg_gate__5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    pipe_regs_reg_gate__6
       (.I0(\pipe_regs_reg[14][4]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .I1(pipe_regs_reg_c_13_n_0),
        .O(pipe_regs_reg_gate__6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    pipe_regs_reg_gate__7
       (.I0(\pipe_regs_reg[14][3]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .I1(pipe_regs_reg_c_13_n_0),
        .O(pipe_regs_reg_gate__7_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    pipe_regs_reg_gate__8
       (.I0(\pipe_regs_reg[14][2]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .I1(pipe_regs_reg_c_13_n_0),
        .O(pipe_regs_reg_gate__8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    pipe_regs_reg_gate__9
       (.I0(\pipe_regs_reg[14][1]_U0_AXI_ADC_Controller_v1_0_S00_AXI_inst_Inst_ADC_Inst_MAV_pipe_regs_reg_c_13_n_0 ),
        .I1(pipe_regs_reg_c_13_n_0),
        .O(pipe_regs_reg_gate__9_n_0));
  CARRY4 sum_reg0_carry
       (.CI(1'b0),
        .CO({sum_reg0_carry_n_0,sum_reg0_carry_n_1,sum_reg0_carry_n_2,sum_reg0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({sum_reg0_carry_i_1_n_0,sum_reg0_carry_i_2_n_0,DI,sum_reg0_carry_i_4_n_0}),
        .O({sum_reg0_carry_n_4,sum_reg0_carry_n_5,sum_reg0_carry_n_6,sum_reg0_carry_n_7}),
        .S({sum_reg0_carry_i_5_n_0,sum_reg0_carry_i_6_n_0,sum_reg0_carry_i_7_n_0,sum_reg0_carry_i_8_n_0}));
  CARRY4 sum_reg0_carry__0
       (.CI(sum_reg0_carry_n_0),
        .CO({sum_reg0_carry__0_n_0,sum_reg0_carry__0_n_1,sum_reg0_carry__0_n_2,sum_reg0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({sum_reg0_carry__0_i_1_n_0,sum_reg0_carry__0_i_2_n_0,sum_reg0_carry__0_i_3_n_0,sum_reg0_carry__0_i_4_n_0}),
        .O({sum_reg0_carry__0_n_4,sum_reg0_carry__0_n_5,sum_reg0_carry__0_n_6,sum_reg0_carry__0_n_7}),
        .S({sum_reg0_carry__0_i_5_n_0,sum_reg0_carry__0_i_6_n_0,sum_reg0_carry__0_i_7_n_0,sum_reg0_carry__0_i_8_n_0}));
  (* HLUTNM = "lutpair5" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    sum_reg0_carry__0_i_1
       (.I0(p_1_in[2]),
        .I1(Q[6]),
        .I2(\pipe_regs_reg[15] [6]),
        .O(sum_reg0_carry__0_i_1_n_0));
  (* HLUTNM = "lutpair4" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    sum_reg0_carry__0_i_2
       (.I0(p_1_in[1]),
        .I1(Q[5]),
        .I2(\pipe_regs_reg[15] [5]),
        .O(sum_reg0_carry__0_i_2_n_0));
  (* HLUTNM = "lutpair3" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    sum_reg0_carry__0_i_3
       (.I0(p_1_in[0]),
        .I1(Q[4]),
        .I2(\pipe_regs_reg[15] [4]),
        .O(sum_reg0_carry__0_i_3_n_0));
  (* HLUTNM = "lutpair2" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    sum_reg0_carry__0_i_4
       (.I0(\sum_reg_reg_n_0_[3] ),
        .I1(Q[3]),
        .I2(\pipe_regs_reg[15] [3]),
        .O(sum_reg0_carry__0_i_4_n_0));
  (* HLUTNM = "lutpair6" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_reg0_carry__0_i_5
       (.I0(p_1_in[3]),
        .I1(Q[7]),
        .I2(\pipe_regs_reg[15] [7]),
        .I3(sum_reg0_carry__0_i_1_n_0),
        .O(sum_reg0_carry__0_i_5_n_0));
  (* HLUTNM = "lutpair5" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_reg0_carry__0_i_6
       (.I0(p_1_in[2]),
        .I1(Q[6]),
        .I2(\pipe_regs_reg[15] [6]),
        .I3(sum_reg0_carry__0_i_2_n_0),
        .O(sum_reg0_carry__0_i_6_n_0));
  (* HLUTNM = "lutpair4" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_reg0_carry__0_i_7
       (.I0(p_1_in[1]),
        .I1(Q[5]),
        .I2(\pipe_regs_reg[15] [5]),
        .I3(sum_reg0_carry__0_i_3_n_0),
        .O(sum_reg0_carry__0_i_7_n_0));
  (* HLUTNM = "lutpair3" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_reg0_carry__0_i_8
       (.I0(p_1_in[0]),
        .I1(Q[4]),
        .I2(\pipe_regs_reg[15] [4]),
        .I3(sum_reg0_carry__0_i_4_n_0),
        .O(sum_reg0_carry__0_i_8_n_0));
  CARRY4 sum_reg0_carry__1
       (.CI(sum_reg0_carry__0_n_0),
        .CO({sum_reg0_carry__1_n_0,sum_reg0_carry__1_n_1,sum_reg0_carry__1_n_2,sum_reg0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({sum_reg0_carry__1_i_1_n_0,sum_reg0_carry__1_i_2_n_0,sum_reg0_carry__1_i_3_n_0,sum_reg0_carry__1_i_4_n_0}),
        .O({sum_reg0_carry__1_n_4,sum_reg0_carry__1_n_5,sum_reg0_carry__1_n_6,sum_reg0_carry__1_n_7}),
        .S({sum_reg0_carry__1_i_5_n_0,sum_reg0_carry__1_i_6_n_0,sum_reg0_carry__1_i_7_n_0,sum_reg0_carry__1_i_8_n_0}));
  (* HLUTNM = "lutpair9" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    sum_reg0_carry__1_i_1
       (.I0(p_1_in[6]),
        .I1(Q[10]),
        .I2(\pipe_regs_reg[15] [10]),
        .O(sum_reg0_carry__1_i_1_n_0));
  (* HLUTNM = "lutpair8" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    sum_reg0_carry__1_i_2
       (.I0(p_1_in[5]),
        .I1(Q[9]),
        .I2(\pipe_regs_reg[15] [9]),
        .O(sum_reg0_carry__1_i_2_n_0));
  (* HLUTNM = "lutpair7" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    sum_reg0_carry__1_i_3
       (.I0(p_1_in[4]),
        .I1(Q[8]),
        .I2(\pipe_regs_reg[15] [8]),
        .O(sum_reg0_carry__1_i_3_n_0));
  (* HLUTNM = "lutpair6" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    sum_reg0_carry__1_i_4
       (.I0(p_1_in[3]),
        .I1(Q[7]),
        .I2(\pipe_regs_reg[15] [7]),
        .O(sum_reg0_carry__1_i_4_n_0));
  LUT4 #(
    .INIT(16'h9669)) 
    sum_reg0_carry__1_i_5
       (.I0(sum_reg0_carry__1_i_1_n_0),
        .I1(Q[11]),
        .I2(p_1_in[7]),
        .I3(\pipe_regs_reg[15] [11]),
        .O(sum_reg0_carry__1_i_5_n_0));
  (* HLUTNM = "lutpair9" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_reg0_carry__1_i_6
       (.I0(p_1_in[6]),
        .I1(Q[10]),
        .I2(\pipe_regs_reg[15] [10]),
        .I3(sum_reg0_carry__1_i_2_n_0),
        .O(sum_reg0_carry__1_i_6_n_0));
  (* HLUTNM = "lutpair8" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_reg0_carry__1_i_7
       (.I0(p_1_in[5]),
        .I1(Q[9]),
        .I2(\pipe_regs_reg[15] [9]),
        .I3(sum_reg0_carry__1_i_3_n_0),
        .O(sum_reg0_carry__1_i_7_n_0));
  (* HLUTNM = "lutpair7" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_reg0_carry__1_i_8
       (.I0(p_1_in[4]),
        .I1(Q[8]),
        .I2(\pipe_regs_reg[15] [8]),
        .I3(sum_reg0_carry__1_i_4_n_0),
        .O(sum_reg0_carry__1_i_8_n_0));
  CARRY4 sum_reg0_carry__2
       (.CI(sum_reg0_carry__1_n_0),
        .CO({NLW_sum_reg0_carry__2_CO_UNCONNECTED[3],sum_reg0_carry__2_n_1,sum_reg0_carry__2_n_2,sum_reg0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,p_1_in[9:8],sum_reg0_carry__2_i_1_n_0}),
        .O({sum_reg0_carry__2_n_4,sum_reg0_carry__2_n_5,sum_reg0_carry__2_n_6,sum_reg0_carry__2_n_7}),
        .S({sum_reg0_carry__2_i_2_n_0,sum_reg0_carry__2_i_3_n_0,sum_reg0_carry__2_i_4_n_0,sum_reg0_carry__2_i_5_n_0}));
  LUT3 #(
    .INIT(8'h8E)) 
    sum_reg0_carry__2_i_1
       (.I0(p_1_in[7]),
        .I1(Q[11]),
        .I2(\pipe_regs_reg[15] [11]),
        .O(sum_reg0_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_reg0_carry__2_i_2
       (.I0(p_1_in[10]),
        .I1(p_1_in[11]),
        .O(sum_reg0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_reg0_carry__2_i_3
       (.I0(p_1_in[9]),
        .I1(p_1_in[10]),
        .O(sum_reg0_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_reg0_carry__2_i_4
       (.I0(p_1_in[8]),
        .I1(p_1_in[9]),
        .O(sum_reg0_carry__2_i_4_n_0));
  LUT4 #(
    .INIT(16'hD42B)) 
    sum_reg0_carry__2_i_5
       (.I0(\pipe_regs_reg[15] [11]),
        .I1(Q[11]),
        .I2(p_1_in[7]),
        .I3(p_1_in[8]),
        .O(sum_reg0_carry__2_i_5_n_0));
  (* HLUTNM = "lutpair1" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    sum_reg0_carry_i_1
       (.I0(\sum_reg_reg_n_0_[2] ),
        .I1(Q[2]),
        .I2(\pipe_regs_reg[15] [2]),
        .O(sum_reg0_carry_i_1_n_0));
  (* HLUTNM = "lutpair0" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    sum_reg0_carry_i_2
       (.I0(\sum_reg_reg_n_0_[1] ),
        .I1(Q[1]),
        .I2(\pipe_regs_reg[15] [1]),
        .O(sum_reg0_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_reg0_carry_i_4
       (.I0(\sum_reg_reg[0]_0 ),
        .I1(Q[0]),
        .O(sum_reg0_carry_i_4_n_0));
  (* HLUTNM = "lutpair2" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_reg0_carry_i_5
       (.I0(\sum_reg_reg_n_0_[3] ),
        .I1(Q[3]),
        .I2(\pipe_regs_reg[15] [3]),
        .I3(sum_reg0_carry_i_1_n_0),
        .O(sum_reg0_carry_i_5_n_0));
  (* HLUTNM = "lutpair1" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_reg0_carry_i_6
       (.I0(\sum_reg_reg_n_0_[2] ),
        .I1(Q[2]),
        .I2(\pipe_regs_reg[15] [2]),
        .I3(sum_reg0_carry_i_2_n_0),
        .O(sum_reg0_carry_i_6_n_0));
  (* HLUTNM = "lutpair0" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_reg0_carry_i_7
       (.I0(\sum_reg_reg_n_0_[1] ),
        .I1(Q[1]),
        .I2(\pipe_regs_reg[15] [1]),
        .I3(DI),
        .O(sum_reg0_carry_i_7_n_0));
  (* HLUTNM = "lutpair10" *) 
  LUT3 #(
    .INIT(8'h96)) 
    sum_reg0_carry_i_8
       (.I0(Q[0]),
        .I1(\sum_reg_reg[0]_0 ),
        .I2(\pipe_regs_reg[15] [0]),
        .O(sum_reg0_carry_i_8_n_0));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry_n_7),
        .Q(\sum_reg_reg[0]_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry__1_n_5),
        .Q(p_1_in[6]));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry__1_n_4),
        .Q(p_1_in[7]));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry__2_n_7),
        .Q(p_1_in[8]));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry__2_n_6),
        .Q(p_1_in[9]));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry__2_n_5),
        .Q(p_1_in[10]));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry__2_n_4),
        .Q(p_1_in[11]));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry_n_6),
        .Q(\sum_reg_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry_n_5),
        .Q(\sum_reg_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry_n_4),
        .Q(\sum_reg_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry__0_n_7),
        .Q(p_1_in[0]));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry__0_n_6),
        .Q(p_1_in[1]));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry__0_n_5),
        .Q(p_1_in[2]));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry__0_n_4),
        .Q(p_1_in[3]));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry__1_n_7),
        .Q(p_1_in[4]));
  FDCE #(
    .INIT(1'b0)) 
    \sum_reg_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\sum_reg_reg[0]_1 ),
        .CLR(s00_axi_aresetn_0),
        .D(sum_reg0_carry__1_n_6),
        .Q(p_1_in[5]));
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

  (* SOFT_HLUTNM = "soft_lutpair11" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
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
   (DI,
    Q,
    p_0_in,
    \bit_count_reg[0]_0 ,
    \sum_reg_reg[3] ,
    E,
    s00_axi_aclk,
    \bit_count_reg[4]_0 ,
    sdata,
    \bit_count_reg[4]_1 );
  output [0:0]DI;
  output [11:0]Q;
  output p_0_in;
  input \bit_count_reg[0]_0 ;
  input [0:0]\sum_reg_reg[3] ;
  input [0:0]E;
  input s00_axi_aclk;
  input \bit_count_reg[4]_0 ;
  input sdata;
  input [0:0]\bit_count_reg[4]_1 ;

  wire [0:0]DI;
  wire [0:0]E;
  wire [11:0]Q;
  wire \bit_count[0]_i_1_n_0 ;
  wire \bit_count[1]_i_1_n_0 ;
  wire \bit_count[2]_i_1_n_0 ;
  wire \bit_count[3]_i_1_n_0 ;
  wire \bit_count[4]_i_2_n_0 ;
  wire [4:0]bit_count_reg;
  wire \bit_count_reg[0]_0 ;
  wire \bit_count_reg[4]_0 ;
  wire [0:0]\bit_count_reg[4]_1 ;
  wire p_0_in;
  wire s00_axi_aclk;
  wire \s_reg_reg_n_0_[0] ;
  wire \s_reg_reg_n_0_[1] ;
  wire sdata;
  wire [0:0]\sum_reg_reg[3] ;

  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \FSM_sequential_state[0]_i_2 
       (.I0(bit_count_reg[4]),
        .I1(bit_count_reg[3]),
        .I2(bit_count_reg[0]),
        .I3(bit_count_reg[1]),
        .I4(bit_count_reg[2]),
        .O(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \bit_count[0]_i_1 
       (.I0(bit_count_reg[0]),
        .I1(\bit_count_reg[0]_0 ),
        .O(\bit_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \bit_count[1]_i_1 
       (.I0(bit_count_reg[1]),
        .I1(bit_count_reg[0]),
        .I2(\bit_count_reg[0]_0 ),
        .O(\bit_count[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h006A)) 
    \bit_count[2]_i_1 
       (.I0(bit_count_reg[2]),
        .I1(bit_count_reg[1]),
        .I2(bit_count_reg[0]),
        .I3(\bit_count_reg[0]_0 ),
        .O(\bit_count[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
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
        .CE(\bit_count_reg[4]_1 ),
        .CLR(\bit_count_reg[4]_0 ),
        .D(\bit_count[0]_i_1_n_0 ),
        .Q(bit_count_reg[0]));
  FDCE #(
    .INIT(1'b0)) 
    \bit_count_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\bit_count_reg[4]_1 ),
        .CLR(\bit_count_reg[4]_0 ),
        .D(\bit_count[1]_i_1_n_0 ),
        .Q(bit_count_reg[1]));
  FDCE #(
    .INIT(1'b0)) 
    \bit_count_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\bit_count_reg[4]_1 ),
        .CLR(\bit_count_reg[4]_0 ),
        .D(\bit_count[2]_i_1_n_0 ),
        .Q(bit_count_reg[2]));
  FDCE #(
    .INIT(1'b0)) 
    \bit_count_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\bit_count_reg[4]_1 ),
        .CLR(\bit_count_reg[4]_0 ),
        .D(\bit_count[3]_i_1_n_0 ),
        .Q(bit_count_reg[3]));
  FDCE #(
    .INIT(1'b0)) 
    \bit_count_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\bit_count_reg[4]_1 ),
        .CLR(\bit_count_reg[4]_0 ),
        .D(\bit_count[4]_i_2_n_0 ),
        .Q(bit_count_reg[4]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[0] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[4]_0 ),
        .D(sdata),
        .Q(\s_reg_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[10] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[4]_0 ),
        .D(Q[7]),
        .Q(Q[8]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[11] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[4]_0 ),
        .D(Q[8]),
        .Q(Q[9]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[12] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[4]_0 ),
        .D(Q[9]),
        .Q(Q[10]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[13] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[4]_0 ),
        .D(Q[10]),
        .Q(Q[11]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[1] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[4]_0 ),
        .D(\s_reg_reg_n_0_[0] ),
        .Q(\s_reg_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[2] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[4]_0 ),
        .D(\s_reg_reg_n_0_[1] ),
        .Q(Q[0]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[3] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[4]_0 ),
        .D(Q[0]),
        .Q(Q[1]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[4] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[4]_0 ),
        .D(Q[1]),
        .Q(Q[2]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[5] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[4]_0 ),
        .D(Q[2]),
        .Q(Q[3]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[6] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[4]_0 ),
        .D(Q[3]),
        .Q(Q[4]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[7] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[4]_0 ),
        .D(Q[4]),
        .Q(Q[5]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[8] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[4]_0 ),
        .D(Q[5]),
        .Q(Q[6]));
  FDCE #(
    .INIT(1'b0)) 
    \s_reg_reg[9] 
       (.C(s00_axi_aclk),
        .CE(E),
        .CLR(\bit_count_reg[4]_0 ),
        .D(Q[6]),
        .Q(Q[7]));
  (* HLUTNM = "lutpair10" *) 
  LUT2 #(
    .INIT(4'hE)) 
    sum_reg0_carry_i_3
       (.I0(Q[0]),
        .I1(\sum_reg_reg[3] ),
        .O(DI));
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
        .axi_rvalid_reg(s00_axi_rvalid),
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
