//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
//Date        : Wed May 13 11:59:17 2026
//Host        : DESKTOP-2F8F5S8 running 64-bit major release  (build 9200)
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (CLK100MHZ,
    ck_rst,
    usb_uart_rxd,
    usb_uart_txd);
  input CLK100MHZ;
  input ck_rst;
  input usb_uart_rxd;
  output usb_uart_txd;

  wire CLK100MHZ;
  wire ck_rst;
  wire usb_uart_rxd;
  wire usb_uart_txd;

  design_1 design_1_i
       (.CLK100MHZ(CLK100MHZ),
        .ck_rst(ck_rst),
        .usb_uart_rxd(usb_uart_rxd),
        .usb_uart_txd(usb_uart_txd));
endmodule
