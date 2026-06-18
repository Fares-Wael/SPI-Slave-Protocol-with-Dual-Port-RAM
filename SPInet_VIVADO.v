// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.1 (win64) Build 5076996 Wed May 22 18:37:14 MDT 2024
// Date        : Sat Mar 15 06:51:48 2025
// Host        : Hegazi running 64-bit major release  (build 9200)
// Command     : write_verilog {D:/Digital IC/SPI Project/SPInet_VIVADO.v}
// Design      : top
// Purpose     : This is a Verilog netlist of the current design or from a specific cell of the design. The output is an
//               IEEE 1364-2001 compliant Verilog HDL file that contains netlist information obtained from the input
//               design files.
// Device      : xc7a35ticpg236-1L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module RAM
   (DOBDO,
    tx_valid,
    mem_reg_0,
    clk_IBUF_BUFG,
    rst_n_IBUF,
    mem_reg_1,
    \r_addr_reg[0]_0 ,
    Q,
    WEA,
    tx_valid_reg_0,
    MISO_reg,
    E,
    \r_addr_reg[0]_1 );
  output [3:0]DOBDO;
  output tx_valid;
  output mem_reg_0;
  input clk_IBUF_BUFG;
  input rst_n_IBUF;
  input mem_reg_1;
  input \r_addr_reg[0]_0 ;
  input [7:0]Q;
  input [0:0]WEA;
  input tx_valid_reg_0;
  input [1:0]MISO_reg;
  input [0:0]E;
  input [0:0]\r_addr_reg[0]_1 ;

  wire \<const0> ;
  wire \<const1> ;
  wire [3:0]DOBDO;
  wire [0:0]E;
  wire [1:0]MISO_reg;
  wire [7:0]Q;
  wire [0:0]WEA;
  wire clk_IBUF_BUFG;
  wire mem_reg_0;
  wire mem_reg_1;
  wire [7:0]r_addr;
  wire \r_addr_reg[0]_0 ;
  wire [0:0]\r_addr_reg[0]_1 ;
  wire rst_n_IBUF;
  wire [6:0]tx_data;
  wire tx_valid;
  wire tx_valid_reg_0;
  wire [7:0]w_addr;

  GND GND
       (.G(\<const0> ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    MISO_i_4
       (.I0(tx_data[6]),
        .I1(tx_data[2]),
        .I2(MISO_reg[0]),
        .I3(tx_data[4]),
        .I4(MISO_reg[1]),
        .I5(tx_data[0]),
        .O(mem_reg_0));
  VCC VCC
       (.P(\<const1> ));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d8" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d8" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "ram_top/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "768" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "7" *) 
  RAMB18E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .INIT_FILE("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("DELAYED_WRITE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(18),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(18)) 
    mem_reg
       (.ADDRARDADDR({\<const1> ,\<const1> ,w_addr,\<const1> ,\<const1> ,\<const1> ,\<const1> }),
        .ADDRBWRADDR({\<const1> ,\<const1> ,r_addr,\<const1> ,\<const1> ,\<const1> ,\<const1> }),
        .CLKARDCLK(clk_IBUF_BUFG),
        .CLKBWRCLK(clk_IBUF_BUFG),
        .DIADI({\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,Q}),
        .DIBDI({\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const0> ,\<const1> ,\<const1> ,\<const1> ,\<const1> ,\<const1> ,\<const1> ,\<const1> ,\<const1> }),
        .DIPADIP({\<const0> ,\<const0> }),
        .DIPBDIP({\<const0> ,\<const0> }),
        .DOBDO({DOBDO[3],tx_data[6],DOBDO[2],tx_data[4],DOBDO[1],tx_data[2],DOBDO[0],tx_data[0]}),
        .ENARDEN(rst_n_IBUF),
        .ENBWREN(mem_reg_1),
        .REGCEAREGCE(\<const0> ),
        .REGCEB(\<const0> ),
        .RSTRAMARSTRAM(\<const0> ),
        .RSTRAMB(\r_addr_reg[0]_0 ),
        .RSTREGARSTREG(\<const0> ),
        .RSTREGB(\<const0> ),
        .WEA({WEA,WEA}),
        .WEBWE({\<const0> ,\<const0> ,\<const0> ,\<const0> }));
  FDRE #(
    .INIT(1'b0)) 
    \r_addr_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\r_addr_reg[0]_1 ),
        .D(Q[0]),
        .Q(r_addr[0]),
        .R(\r_addr_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \r_addr_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\r_addr_reg[0]_1 ),
        .D(Q[1]),
        .Q(r_addr[1]),
        .R(\r_addr_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \r_addr_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\r_addr_reg[0]_1 ),
        .D(Q[2]),
        .Q(r_addr[2]),
        .R(\r_addr_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \r_addr_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(\r_addr_reg[0]_1 ),
        .D(Q[3]),
        .Q(r_addr[3]),
        .R(\r_addr_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \r_addr_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(\r_addr_reg[0]_1 ),
        .D(Q[4]),
        .Q(r_addr[4]),
        .R(\r_addr_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \r_addr_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(\r_addr_reg[0]_1 ),
        .D(Q[5]),
        .Q(r_addr[5]),
        .R(\r_addr_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \r_addr_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(\r_addr_reg[0]_1 ),
        .D(Q[6]),
        .Q(r_addr[6]),
        .R(\r_addr_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \r_addr_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(\r_addr_reg[0]_1 ),
        .D(Q[7]),
        .Q(r_addr[7]),
        .R(\r_addr_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    tx_valid_reg
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .D(tx_valid_reg_0),
        .Q(tx_valid),
        .R(\<const0> ));
  FDRE #(
    .INIT(1'b0)) 
    \w_addr_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(Q[0]),
        .Q(w_addr[0]),
        .R(\r_addr_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \w_addr_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(Q[1]),
        .Q(w_addr[1]),
        .R(\r_addr_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \w_addr_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(Q[2]),
        .Q(w_addr[2]),
        .R(\r_addr_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \w_addr_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(Q[3]),
        .Q(w_addr[3]),
        .R(\r_addr_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \w_addr_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(Q[4]),
        .Q(w_addr[4]),
        .R(\r_addr_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \w_addr_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(Q[5]),
        .Q(w_addr[5]),
        .R(\r_addr_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \w_addr_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(Q[6]),
        .Q(w_addr[6]),
        .R(\r_addr_reg[0]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \w_addr_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(E),
        .D(Q[7]),
        .Q(w_addr[7]),
        .R(\r_addr_reg[0]_0 ));
endmodule

module SPI
   (MISO_OBUF,
    rst_n,
    Q,
    tx_valid_reg,
    \rx_data_reg[7]_0 ,
    \rx_data_reg[8]_0 ,
    WEA,
    E,
    rx_valid_reg_0,
    clk_IBUF_BUFG,
    rst_n_IBUF,
    MOSI_IBUF,
    tx_valid,
    MISO_reg_0,
    DOBDO,
    SS_n_IBUF);
  output MISO_OBUF;
  output rst_n;
  output [1:0]Q;
  output tx_valid_reg;
  output [7:0]\rx_data_reg[7]_0 ;
  output \rx_data_reg[8]_0 ;
  output [0:0]WEA;
  output [0:0]E;
  output [0:0]rx_valid_reg_0;
  input clk_IBUF_BUFG;
  input rst_n_IBUF;
  input MOSI_IBUF;
  input tx_valid;
  input MISO_reg_0;
  input [3:0]DOBDO;
  input SS_n_IBUF;

  wire \<const0> ;
  wire \<const1> ;
  wire [3:0]DOBDO;
  wire [0:0]E;
  wire \FSM_gray_ns_reg[2]_i_2_n_0 ;
  wire GND_2;
  wire MISO_OBUF;
  wire MISO_i_1_n_0;
  wire MISO_i_2_n_0;
  wire MISO_i_3_n_0;
  wire MISO_i_5_n_0;
  wire MISO_i_6_n_0;
  wire MISO_reg_0;
  wire MOSI_IBUF;
  wire [1:0]Q;
  wire SS_n_IBUF;
  wire VCC_2;
  wire [0:0]WEA;
  wire clk_IBUF_BUFG;
  wire [3:0]counter1;
  wire \counter1[3]_i_2_n_0 ;
  wire \counter1_reg_n_0_[0] ;
  wire \counter1_reg_n_0_[1] ;
  wire \counter1_reg_n_0_[2] ;
  wire \counter1_reg_n_0_[3] ;
  wire [3:0]counter2;
  wire \counter2[3]_i_1_n_0 ;
  wire \counter2[3]_i_3_n_0 ;
  wire \counter2[3]_i_4_n_0 ;
  wire \counter2_reg_n_0_[0] ;
  wire \counter2_reg_n_0_[3] ;
  wire [2:0]cs;
  wire [8:1]in21;
  wire [2:0]ns;
  wire [2:0]ns__0;
  wire p_0_in;
  wire read_state_i_1_n_0;
  wire read_state_i_2_n_0;
  wire read_state_i_3_n_0;
  wire read_state_i_4_n_0;
  wire read_state_i_5_n_0;
  wire read_state_reg_n_0;
  wire rst_n;
  wire rst_n_IBUF;
  wire [9:8]rx_data;
  wire [9:0]rx_data1_in;
  wire \rx_data[9]_i_1_n_0 ;
  wire [7:0]\rx_data_reg[7]_0 ;
  wire \rx_data_reg[8]_0 ;
  wire rx_valid;
  wire rx_valid_i_1_n_0;
  wire rx_valid_i_2_n_0;
  wire rx_valid_i_3_n_0;
  wire [0:0]rx_valid_reg_0;
  wire [0:0]shift_reg;
  wire \shift_reg[9]_i_1_n_0 ;
  wire \shift_reg_reg_n_0_[8] ;
  wire tx_valid;
  wire tx_valid_reg;

  LUT1 #(
    .INIT(2'h1)) 
    \FSM_gray_cs[2]_i_1 
       (.I0(rst_n_IBUF),
        .O(rst_n));
  (* FSM_ENCODED_STATES = "CHK_CMD:001,WRITE:011,READ_ADD:010,IDLE:000,READ_DATA:110" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_gray_cs_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .CLR(rst_n),
        .D(ns[0]),
        .Q(cs[0]));
  (* FSM_ENCODED_STATES = "CHK_CMD:001,WRITE:011,READ_ADD:010,IDLE:000,READ_DATA:110" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_gray_cs_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .CLR(rst_n),
        .D(ns[1]),
        .Q(cs[1]));
  (* FSM_ENCODED_STATES = "CHK_CMD:001,WRITE:011,READ_ADD:010,IDLE:000,READ_DATA:110" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_gray_cs_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .CLR(rst_n),
        .D(ns[2]),
        .Q(cs[2]));
  (* XILINX_LEGACY_PRIM = "LD" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE GND:CLR" *) 
  LDCE #(
    .INIT(1'b0)) 
    \FSM_gray_ns_reg[0] 
       (.CLR(GND_2),
        .D(ns__0[0]),
        .G(\FSM_gray_ns_reg[2]_i_2_n_0 ),
        .GE(VCC_2),
        .Q(ns[0]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h00000C07)) 
    \FSM_gray_ns_reg[0]_i_1 
       (.I0(MOSI_IBUF),
        .I1(cs[0]),
        .I2(cs[2]),
        .I3(cs[1]),
        .I4(SS_n_IBUF),
        .O(ns__0[0]));
  (* XILINX_LEGACY_PRIM = "LD" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE GND:CLR" *) 
  LDCE #(
    .INIT(1'b0)) 
    \FSM_gray_ns_reg[1] 
       (.CLR(GND_2),
        .D(ns__0[1]),
        .G(\FSM_gray_ns_reg[2]_i_2_n_0 ),
        .GE(VCC_2),
        .Q(ns[1]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h3332)) 
    \FSM_gray_ns_reg[1]_i_1 
       (.I0(cs[0]),
        .I1(SS_n_IBUF),
        .I2(cs[1]),
        .I3(cs[2]),
        .O(ns__0[1]));
  (* XILINX_LEGACY_PRIM = "LD" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE GND:CLR" *) 
  LDCE #(
    .INIT(1'b0)) 
    \FSM_gray_ns_reg[2] 
       (.CLR(GND_2),
        .D(ns__0[2]),
        .G(\FSM_gray_ns_reg[2]_i_2_n_0 ),
        .GE(VCC_2),
        .Q(ns[2]));
  LUT6 #(
    .INIT(64'h0000FFFF00000800)) 
    \FSM_gray_ns_reg[2]_i_1 
       (.I0(MOSI_IBUF),
        .I1(cs[0]),
        .I2(cs[1]),
        .I3(read_state_reg_n_0),
        .I4(SS_n_IBUF),
        .I5(cs[2]),
        .O(ns__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h4F)) 
    \FSM_gray_ns_reg[2]_i_2 
       (.I0(cs[0]),
        .I1(cs[1]),
        .I2(cs[2]),
        .O(\FSM_gray_ns_reg[2]_i_2_n_0 ));
  GND GND
       (.G(\<const0> ));
  GND GND_1
       (.G(GND_2));
  LUT4 #(
    .INIT(16'h400F)) 
    MISO_i_1
       (.I0(cs[0]),
        .I1(tx_valid),
        .I2(cs[2]),
        .I3(cs[1]),
        .O(MISO_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFEAAA)) 
    MISO_i_2
       (.I0(MISO_i_3_n_0),
        .I1(MISO_reg_0),
        .I2(\counter2[3]_i_4_n_0 ),
        .I3(\counter2_reg_n_0_[0] ),
        .I4(MISO_i_5_n_0),
        .I5(MISO_i_6_n_0),
        .O(MISO_i_2_n_0));
  LUT6 #(
    .INIT(64'h0808080000000800)) 
    MISO_i_3
       (.I0(\counter2[3]_i_4_n_0 ),
        .I1(Q[0]),
        .I2(\counter2_reg_n_0_[0] ),
        .I3(DOBDO[0]),
        .I4(Q[1]),
        .I5(DOBDO[2]),
        .O(MISO_i_3_n_0));
  LUT6 #(
    .INIT(64'h0000000000000080)) 
    MISO_i_5
       (.I0(\counter2[3]_i_4_n_0 ),
        .I1(DOBDO[3]),
        .I2(\counter2_reg_n_0_[3] ),
        .I3(Q[1]),
        .I4(\counter2_reg_n_0_[0] ),
        .I5(Q[0]),
        .O(MISO_i_5_n_0));
  LUT6 #(
    .INIT(64'h0000000000002000)) 
    MISO_i_6
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(DOBDO[1]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\counter2_reg_n_0_[0] ),
        .O(MISO_i_6_n_0));
  FDRE #(
    .INIT(1'b0)) 
    MISO_reg
       (.C(clk_IBUF_BUFG),
        .CE(MISO_i_1_n_0),
        .D(MISO_i_2_n_0),
        .Q(MISO_OBUF),
        .R(rst_n));
  VCC VCC
       (.P(\<const1> ));
  VCC VCC_1
       (.P(VCC_2));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h002A)) 
    \counter1[0]_i_1 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(cs[2]),
        .I3(\counter1_reg_n_0_[0] ),
        .O(counter1[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h002A2A00)) 
    \counter1[1]_i_1 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(cs[2]),
        .I3(\counter1_reg_n_0_[1] ),
        .I4(\counter1_reg_n_0_[0] ),
        .O(counter1[1]));
  LUT6 #(
    .INIT(64'h002A2A002A002A00)) 
    \counter1[2]_i_1 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(cs[2]),
        .I3(\counter1_reg_n_0_[2] ),
        .I4(\counter1_reg_n_0_[0] ),
        .I5(\counter1_reg_n_0_[1] ),
        .O(counter1[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \counter1[3]_i_1 
       (.I0(\counter1[3]_i_2_n_0 ),
        .I1(\counter1_reg_n_0_[3] ),
        .I2(\counter1_reg_n_0_[2] ),
        .I3(\counter1_reg_n_0_[1] ),
        .I4(\counter1_reg_n_0_[0] ),
        .O(counter1[3]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h70)) 
    \counter1[3]_i_2 
       (.I0(cs[2]),
        .I1(cs[0]),
        .I2(cs[1]),
        .O(\counter1[3]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter1_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\shift_reg[9]_i_1_n_0 ),
        .D(counter1[0]),
        .Q(\counter1_reg_n_0_[0] ),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \counter1_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\shift_reg[9]_i_1_n_0 ),
        .D(counter1[1]),
        .Q(\counter1_reg_n_0_[1] ),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \counter1_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\shift_reg[9]_i_1_n_0 ),
        .D(counter1[2]),
        .Q(\counter1_reg_n_0_[2] ),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \counter1_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(\shift_reg[9]_i_1_n_0 ),
        .D(counter1[3]),
        .Q(\counter1_reg_n_0_[3] ),
        .R(rst_n));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \counter2[0]_i_1 
       (.I0(cs[0]),
        .I1(cs[1]),
        .I2(\counter2_reg_n_0_[0] ),
        .O(counter2[0]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h4004)) 
    \counter2[1]_i_1 
       (.I0(cs[0]),
        .I1(cs[1]),
        .I2(Q[0]),
        .I3(\counter2_reg_n_0_[0] ),
        .O(counter2[1]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h40404004)) 
    \counter2[2]_i_1 
       (.I0(cs[0]),
        .I1(cs[1]),
        .I2(Q[1]),
        .I3(\counter2_reg_n_0_[0] ),
        .I4(Q[0]),
        .O(counter2[2]));
  LUT6 #(
    .INIT(64'h00E000000000FFFF)) 
    \counter2[3]_i_1 
       (.I0(\counter2_reg_n_0_[3] ),
        .I1(\counter2[3]_i_3_n_0 ),
        .I2(tx_valid),
        .I3(cs[0]),
        .I4(cs[2]),
        .I5(cs[1]),
        .O(\counter2[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFE010000FFFFFFFF)) 
    \counter2[3]_i_2 
       (.I0(Q[1]),
        .I1(\counter2_reg_n_0_[0] ),
        .I2(Q[0]),
        .I3(\counter2_reg_n_0_[3] ),
        .I4(\counter2[3]_i_4_n_0 ),
        .I5(cs[2]),
        .O(counter2[3]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \counter2[3]_i_3 
       (.I0(Q[0]),
        .I1(\counter2_reg_n_0_[0] ),
        .I2(Q[1]),
        .O(\counter2[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \counter2[3]_i_4 
       (.I0(cs[1]),
        .I1(cs[0]),
        .O(\counter2[3]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter2_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\counter2[3]_i_1_n_0 ),
        .D(counter2[0]),
        .Q(\counter2_reg_n_0_[0] ),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \counter2_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\counter2[3]_i_1_n_0 ),
        .D(counter2[1]),
        .Q(Q[0]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \counter2_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\counter2[3]_i_1_n_0 ),
        .D(counter2[2]),
        .Q(Q[1]),
        .R(rst_n));
  FDSE #(
    .INIT(1'b1)) 
    \counter2_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(\counter2[3]_i_1_n_0 ),
        .D(counter2[3]),
        .Q(\counter2_reg_n_0_[3] ),
        .S(rst_n));
  LUT4 #(
    .INIT(16'h80FF)) 
    mem_reg_i_1
       (.I0(rx_data[8]),
        .I1(rx_data[9]),
        .I2(rx_valid),
        .I3(rst_n_IBUF),
        .O(\rx_data_reg[8]_0 ));
  LUT3 #(
    .INIT(8'h20)) 
    mem_reg_i_2
       (.I0(rx_valid),
        .I1(rx_data[9]),
        .I2(rx_data[8]),
        .O(WEA));
  LUT3 #(
    .INIT(8'h20)) 
    \r_addr[7]_i_1 
       (.I0(rx_valid),
        .I1(rx_data[8]),
        .I2(rx_data[9]),
        .O(rx_valid_reg_0));
  LUT6 #(
    .INIT(64'hF0EA002A00000000)) 
    read_state_i_1
       (.I0(read_state_reg_n_0),
        .I1(read_state_i_2_n_0),
        .I2(read_state_i_3_n_0),
        .I3(read_state_i_4_n_0),
        .I4(read_state_i_5_n_0),
        .I5(rst_n_IBUF),
        .O(read_state_i_1_n_0));
  LUT6 #(
    .INIT(64'h2000000000002000)) 
    read_state_i_2
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(p_0_in),
        .I3(rst_n_IBUF),
        .I4(cs[2]),
        .I5(\shift_reg_reg_n_0_[8] ),
        .O(read_state_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h1000)) 
    read_state_i_3
       (.I0(\counter1_reg_n_0_[2] ),
        .I1(\counter1_reg_n_0_[0] ),
        .I2(\counter1_reg_n_0_[3] ),
        .I3(\counter1_reg_n_0_[1] ),
        .O(read_state_i_3_n_0));
  LUT6 #(
    .INIT(64'h0800080008000000)) 
    read_state_i_4
       (.I0(cs[2]),
        .I1(cs[1]),
        .I2(cs[0]),
        .I3(tx_valid),
        .I4(\counter2[3]_i_3_n_0 ),
        .I5(\counter2_reg_n_0_[3] ),
        .O(read_state_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h04)) 
    read_state_i_5
       (.I0(cs[2]),
        .I1(p_0_in),
        .I2(\shift_reg_reg_n_0_[8] ),
        .O(read_state_i_5_n_0));
  FDRE #(
    .INIT(1'b0)) 
    read_state_reg
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .D(read_state_i_1_n_0),
        .Q(read_state_reg_n_0),
        .R(\<const0> ));
  LUT6 #(
    .INIT(64'h3F002A0000000000)) 
    \rx_data[9]_i_1 
       (.I0(\counter1_reg_n_0_[1] ),
        .I1(cs[2]),
        .I2(cs[0]),
        .I3(cs[1]),
        .I4(\counter1_reg_n_0_[2] ),
        .I5(\counter1_reg_n_0_[3] ),
        .O(\rx_data[9]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h70)) 
    \rx_data[9]_i_2 
       (.I0(cs[0]),
        .I1(cs[2]),
        .I2(p_0_in),
        .O(rx_data1_in[9]));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(rx_data1_in[0]),
        .Q(\rx_data_reg[7]_0 [0]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(rx_data1_in[1]),
        .Q(\rx_data_reg[7]_0 [1]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(rx_data1_in[2]),
        .Q(\rx_data_reg[7]_0 [2]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(rx_data1_in[3]),
        .Q(\rx_data_reg[7]_0 [3]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(rx_data1_in[4]),
        .Q(\rx_data_reg[7]_0 [4]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(rx_data1_in[5]),
        .Q(\rx_data_reg[7]_0 [5]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(rx_data1_in[6]),
        .Q(\rx_data_reg[7]_0 [6]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(rx_data1_in[7]),
        .Q(\rx_data_reg[7]_0 [7]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(rx_data1_in[8]),
        .Q(rx_data[8]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(\rx_data[9]_i_1_n_0 ),
        .D(rx_data1_in[9]),
        .Q(rx_data[9]),
        .R(rst_n));
  LUT6 #(
    .INIT(64'hFEEE022200000000)) 
    rx_valid_i_1
       (.I0(rx_valid),
        .I1(\counter2[3]_i_1_n_0 ),
        .I2(read_state_i_3_n_0),
        .I3(\FSM_gray_ns_reg[2]_i_2_n_0 ),
        .I4(rx_valid_i_2_n_0),
        .I5(rst_n_IBUF),
        .O(rx_valid_i_1_n_0));
  LUT6 #(
    .INIT(64'h00800C8000000000)) 
    rx_valid_i_2
       (.I0(rx_valid_i_3_n_0),
        .I1(read_state_i_3_n_0),
        .I2(p_0_in),
        .I3(cs[0]),
        .I4(cs[2]),
        .I5(cs[1]),
        .O(rx_valid_i_2_n_0));
  LUT5 #(
    .INIT(32'h1F0000FF)) 
    rx_valid_i_3
       (.I0(\counter2_reg_n_0_[3] ),
        .I1(\counter2[3]_i_3_n_0 ),
        .I2(tx_valid),
        .I3(cs[2]),
        .I4(\shift_reg_reg_n_0_[8] ),
        .O(rx_valid_i_3_n_0));
  FDRE #(
    .INIT(1'b0)) 
    rx_valid_reg
       (.C(clk_IBUF_BUFG),
        .CE(\<const1> ),
        .D(rx_valid_i_1_n_0),
        .Q(rx_valid),
        .R(\<const0> ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h2A00)) 
    \shift_reg[0]_i_1 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(cs[2]),
        .I3(MOSI_IBUF),
        .O(shift_reg));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h2A00)) 
    \shift_reg[1]_i_1 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(cs[2]),
        .I3(in21[1]),
        .O(rx_data1_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h2A00)) 
    \shift_reg[2]_i_1 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(cs[2]),
        .I3(in21[2]),
        .O(rx_data1_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h2A00)) 
    \shift_reg[3]_i_1 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(cs[2]),
        .I3(in21[3]),
        .O(rx_data1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h2A00)) 
    \shift_reg[4]_i_1 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(cs[2]),
        .I3(in21[4]),
        .O(rx_data1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h2A00)) 
    \shift_reg[5]_i_1 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(cs[2]),
        .I3(in21[5]),
        .O(rx_data1_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h2A00)) 
    \shift_reg[6]_i_1 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(cs[2]),
        .I3(in21[6]),
        .O(rx_data1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h2A00)) 
    \shift_reg[7]_i_1 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(cs[2]),
        .I3(in21[7]),
        .O(rx_data1_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h2A00)) 
    \shift_reg[8]_i_1 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(cs[2]),
        .I3(in21[8]),
        .O(rx_data1_in[7]));
  LUT6 #(
    .INIT(64'h105F105F105F30FF)) 
    \shift_reg[9]_i_1 
       (.I0(\counter1_reg_n_0_[3] ),
        .I1(cs[0]),
        .I2(cs[1]),
        .I3(cs[2]),
        .I4(\counter1_reg_n_0_[1] ),
        .I5(\counter1_reg_n_0_[2] ),
        .O(\shift_reg[9]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h2A00)) 
    \shift_reg[9]_i_2 
       (.I0(cs[1]),
        .I1(cs[0]),
        .I2(cs[2]),
        .I3(\shift_reg_reg_n_0_[8] ),
        .O(rx_data1_in[8]));
  FDRE #(
    .INIT(1'b0)) 
    \shift_reg_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\shift_reg[9]_i_1_n_0 ),
        .D(shift_reg),
        .Q(in21[1]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \shift_reg_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\shift_reg[9]_i_1_n_0 ),
        .D(rx_data1_in[0]),
        .Q(in21[2]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \shift_reg_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\shift_reg[9]_i_1_n_0 ),
        .D(rx_data1_in[1]),
        .Q(in21[3]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \shift_reg_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(\shift_reg[9]_i_1_n_0 ),
        .D(rx_data1_in[2]),
        .Q(in21[4]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \shift_reg_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(\shift_reg[9]_i_1_n_0 ),
        .D(rx_data1_in[3]),
        .Q(in21[5]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \shift_reg_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(\shift_reg[9]_i_1_n_0 ),
        .D(rx_data1_in[4]),
        .Q(in21[6]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \shift_reg_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(\shift_reg[9]_i_1_n_0 ),
        .D(rx_data1_in[5]),
        .Q(in21[7]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \shift_reg_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(\shift_reg[9]_i_1_n_0 ),
        .D(rx_data1_in[6]),
        .Q(in21[8]),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \shift_reg_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(\shift_reg[9]_i_1_n_0 ),
        .D(rx_data1_in[7]),
        .Q(\shift_reg_reg_n_0_[8] ),
        .R(rst_n));
  FDRE #(
    .INIT(1'b0)) 
    \shift_reg_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(\shift_reg[9]_i_1_n_0 ),
        .D(rx_data1_in[8]),
        .Q(p_0_in),
        .R(rst_n));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hE2220000)) 
    tx_valid_i_1
       (.I0(tx_valid),
        .I1(rx_valid),
        .I2(rx_data[9]),
        .I3(rx_data[8]),
        .I4(rst_n_IBUF),
        .O(tx_valid_reg));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \w_addr[7]_i_1 
       (.I0(rx_valid),
        .I1(rx_data[9]),
        .I2(rx_data[8]),
        .O(E));
endmodule

(* ADDR_SIZE = "8" *) (* CHK_CMD = "3'b001" *) (* IDLE = "3'b000" *) 
(* MEM_DEPTH = "256" *) (* READ_ADD = "3'b011" *) (* READ_DATA = "3'b100" *) 
(* WRITE = "3'b010" *) 
(* STRUCTURAL_NETLIST = "yes" *)
module top
   (MOSI,
    MISO,
    SS_n,
    clk,
    rst_n);
  input MOSI;
  output MISO;
  input SS_n;
  input clk;
  input rst_n;

  wire MISO;
  wire MISO_OBUF;
  wire MOSI;
  wire MOSI_IBUF;
  wire SS_n;
  wire SS_n_IBUF;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire mem;
  wire r_addr__0;
  wire ram_top_n_5;
  wire rst_n;
  wire rst_n_IBUF;
  wire [7:0]rx_data;
  wire spi_top_n_1;
  wire spi_top_n_13;
  wire spi_top_n_2;
  wire spi_top_n_3;
  wire spi_top_n_4;
  wire [7:1]tx_data;
  wire tx_valid;
  wire w_addr__0;

  OBUF MISO_OBUF_inst
       (.I(MISO_OBUF),
        .O(MISO));
  IBUF MOSI_IBUF_inst
       (.I(MOSI),
        .O(MOSI_IBUF));
  IBUF SS_n_IBUF_inst
       (.I(SS_n),
        .O(SS_n_IBUF));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  RAM ram_top
       (.DOBDO({tx_data[7],tx_data[5],tx_data[3],tx_data[1]}),
        .E(w_addr__0),
        .MISO_reg({spi_top_n_2,spi_top_n_3}),
        .Q(rx_data),
        .WEA(mem),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .mem_reg_0(ram_top_n_5),
        .mem_reg_1(spi_top_n_13),
        .\r_addr_reg[0]_0 (spi_top_n_1),
        .\r_addr_reg[0]_1 (r_addr__0),
        .rst_n_IBUF(rst_n_IBUF),
        .tx_valid(tx_valid),
        .tx_valid_reg_0(spi_top_n_4));
  IBUF rst_n_IBUF_inst
       (.I(rst_n),
        .O(rst_n_IBUF));
  SPI spi_top
       (.DOBDO({tx_data[7],tx_data[5],tx_data[3],tx_data[1]}),
        .E(w_addr__0),
        .MISO_OBUF(MISO_OBUF),
        .MISO_reg_0(ram_top_n_5),
        .MOSI_IBUF(MOSI_IBUF),
        .Q({spi_top_n_2,spi_top_n_3}),
        .SS_n_IBUF(SS_n_IBUF),
        .WEA(mem),
        .clk_IBUF_BUFG(clk_IBUF_BUFG),
        .rst_n(spi_top_n_1),
        .rst_n_IBUF(rst_n_IBUF),
        .\rx_data_reg[7]_0 (rx_data),
        .\rx_data_reg[8]_0 (spi_top_n_13),
        .rx_valid_reg_0(r_addr__0),
        .tx_valid(tx_valid),
        .tx_valid_reg(spi_top_n_4));
endmodule
