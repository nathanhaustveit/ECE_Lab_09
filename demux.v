`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/21/2025 09:36:39 AM
// Design Name: 
// Module Name: demux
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

//library = 00
//fire = 01
//school = 10
//ribs = 11

//
module demux(
    input [3:0] In,
    input [1:0] Sel,
    input enable,
    output [3:0] Y1, Y2, Y3, Y4
);

assign Y1 = enable ? (Sel == 2'b00 ? In : 'b00) : 0;
assign Y2 = enable ? (Sel == 2'b01 ? In : 'b00) : 0;
assign Y3 = enable ? (Sel == 2'b10 ? In : 'b00) : 0;
assign Y4 = enable ? (Sel == 2'b11 ? In : 'b00) : 0;
    


endmodule
