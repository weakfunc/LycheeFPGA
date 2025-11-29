`timescale 1ns / 1ps
//****************************************VSCODE PLUG-IN**********************************//
//----------------------------------------------------------------------------------------
// IDE :                   VSCODE plug-in 
// VSCODE plug-in version: Verilog-Hdl-Format-3.8.20250805
// VSCODE plug-in author : Jiang Percy
//----------------------------------------------------------------------------------------
//****************************************Copyright (c)***********************************//
// Copyright(C)            Please Write Company name
// All rights reserved     
// File name:              top_tb.v
// Last modified Date:     2025/11/29 10:41:52
// Last Version:           V1.0
// Descriptions:           
//----------------------------------------------------------------------------------------
// Created by:             Please Write You Name 
// Created date:           2025/11/29 10:41:52
// Version:                V1.0
// Descriptions:           
//                         
//----------------------------------------------------------------------------------------
//****************************************************************************************//

module    top_tb();



    reg                                 clk                         ;
    reg                                 rst_n                       ;
    wire               [  15: 0]        sin_data                    ;
    wire               [  15: 0]        cos_data                    ;
    wire                                data_en                     ;

    initial begin                                            
        rst_n = 0   ;                          
        clk = 0     ;                     
    #10                                           
        rst_n = 1   ;                          
    end                                              

    always # (10) clk = ~clk ;   //50M                 

// wire a;
dds_gen udds_gen (
   .aclk                    (clk                    ),// input wire aclk
   .s_axis_config_tvalid    (1'b1                      ),// input wire s_axis_config_tvalid
   .s_axis_config_tdata     (32'd85899346               ),// input wire [31 : 0] s_axis_config_tdata
   .m_axis_data_tvalid      (data_en                ),// output wire m_axis_data_tvalid
   .m_axis_data_tdata       ({sin_data,cos_data}    ) // output wire [31 : 0] m_axis_data_tdata
);



endmodule                                                  