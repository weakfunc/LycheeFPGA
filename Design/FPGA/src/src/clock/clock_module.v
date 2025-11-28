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
// Last modified Date:     2025/11/28 23:53:50
// Last Version:           V1.0
// Descriptions:           
//----------------------------------------------------------------------------------------
// Created by:             Please Write You Name 
// Created date:           2025/11/28 23:53:50
// mail      :             Please Write mail 
// Version:                V1.0
// TEXT NAME:              clock_module.v
// PATH:                   E:\Desktop\LycheeFPGA\Design\FPGA\src\src\clock\clock_module.v
// Descriptions:           
//                         
//----------------------------------------------------------------------------------------
//****************************************************************************************//

module clock_module(
    input                                                 pl_clk              ,
    output                                                sys_clk             ,
    output                                                sys_rstn             
);

sys_pll usys_pll
    (
    // Clock out ports
    .clk_out1   (sys_clk   ),// output clk_out1
    // Status an
    .resetn     (1         ),// input resetn
    .locked     (sys_rstn  ),// output locked
   // Clock in p
    .clk_in1    (pl_clk    ) 
    );                              


endmodule