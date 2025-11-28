`timescale 1ns / 1ps
//****************************************VSCODE PLUG-IN**********************************//
//----------------------------------------------------------------------------------------
// IDE :                   VSCODE     
// VSCODE plug-in version: Verilog-Hdl-Format-3.8.20250805
// VSCODE plug-in author : Jiang Percy
//----------------------------------------------------------------------------------------
//****************************************Copyright (c)***********************************//
// Copyright(C)            Please Write Company name
// All rights reserved     
// File name:              
// Last modified Date:     2025/11/28 21:35:45
// Last Version:           V1.0
// Descriptions:           
//----------------------------------------------------------------------------------------
// Created by:             Please Write You Name 
// Created date:           2025/11/28 21:35:45
// mail      :             Please Write mail 
// Version:                V1.0
// TEXT NAME:              top.v
// PATH:                   E:\Desktop\Electronic_Signal\Design\FPGA\src\top\top.v
// Descriptions:           
//                         
//----------------------------------------------------------------------------------------
//****************************************************************************************//

module top(
    input                                                 pl_clk              ,

    inout                   [  14: 0]                     DDR_addr            ,
    inout                   [   2: 0]                     DDR_ba              ,
    inout                                                 DDR_cas_n           ,
    inout                                                 DDR_ck_n            ,
    inout                                                 DDR_ck_p            ,
    inout                                                 DDR_cke             ,
    inout                                                 DDR_cs_n            ,
    inout                   [   3: 0]                     DDR_dm              ,
    inout                   [  31: 0]                     DDR_dq              ,
    inout                   [   3: 0]                     DDR_dqs_n           ,
    inout                   [   3: 0]                     DDR_dqs_p           ,
    inout                                                 DDR_odt             ,
    inout                                                 DDR_ras_n           ,
    inout                                                 DDR_reset_n         ,
    inout                                                 DDR_we_n            ,

    inout                                                 FIXED_IO_ddr_vrn    ,
    inout                                                 FIXED_IO_ddr_vrp    ,
    inout                   [  53: 0]                     FIXED_IO_mio        ,
    inout                                                 FIXED_IO_ps_clk     ,
    inout                                                 FIXED_IO_ps_porb    ,
    inout                                                 FIXED_IO_ps_srstb   
);
//-------------------------------------------clk/reset------------------------------------------
    wire                                FCLK_50M                    ;
    wire                                FCLK_RSTN                   ;
    wire                                sys_clk                     ;//50m
    wire                                sys_rstn                    ;

    wire               [  15: 0]        sin_data                    ;
    wire               [  15: 0]        cos_data                    ;
    wire                                data_en                     ;




clock_module u_clock_module(
    .pl_clk                             (pl_clk                    ),
    .sys_clk                            (sys_clk                   ),
    .sys_rstn                           (sys_rstn                  )
);


// phase=fo*2^32/fs  
// fs=1e6 ->phase=85899346
dds_gen udds_gen (
    .aclk                               (sys_clk                   ),// input wire aclk
    .s_axis_config_tvalid               (1                         ),// input wire s_axis_config_tvalid
    .s_axis_config_tdata                (85899346                  ),// input wire [31 : 0] s_axis_config_tdata
    .m_axis_data_tvalid                 (data_en                   ),// output wire m_axis_data_tvalid
    .m_axis_data_tdata                  ({sin_data,cos_data}       ) // output wire [31 : 0] m_axis_data_tdata

);

ila_dds uila_dds (
	.clk(sys_clk), // input wire clk
	.probe0(sin_data), // input wire [15:0]  probe0  
	.probe1(cos_data), // input wire [15:0]  probe1 
	.probe2(data_en) // input wire [0:0]  probe2
);


mcu_design_wrapper umcu_design_wrapper
    (
    .DDR_addr                           (DDR_addr                  ),
    .DDR_ba                             (DDR_ba                    ),
    .DDR_cas_n                          (DDR_cas_n                 ),
    .DDR_ck_n                           (DDR_ck_n                  ),
    .DDR_ck_p                           (DDR_ck_p                  ),
    .DDR_cke                            (DDR_cke                   ),
    .DDR_cs_n                           (DDR_cs_n                  ),
    .DDR_dm                             (DDR_dm                    ),
    .DDR_dq                             (DDR_dq                    ),
    .DDR_dqs_n                          (DDR_dqs_n                 ),
    .DDR_dqs_p                          (DDR_dqs_p                 ),
    .DDR_odt                            (DDR_odt                   ),
    .DDR_ras_n                          (DDR_ras_n                 ),
    .DDR_reset_n                        (DDR_reset_n               ),
    .DDR_we_n                           (DDR_we_n                  ),
    .FCLK_50M                           (FCLK_50M                  ),
    .FCLK_RSTN                          (FCLK_RSTN                 ),
    .FIXED_IO_ddr_vrn                   (FIXED_IO_ddr_vrn          ),
    .FIXED_IO_ddr_vrp                   (FIXED_IO_ddr_vrp          ),
    .FIXED_IO_mio                       (FIXED_IO_mio              ),
    .FIXED_IO_ps_clk                    (FIXED_IO_ps_clk           ),
    .FIXED_IO_ps_porb                   (FIXED_IO_ps_porb          ),
    .FIXED_IO_ps_srstb                  (FIXED_IO_ps_srstb         ) 
    );

endmodule