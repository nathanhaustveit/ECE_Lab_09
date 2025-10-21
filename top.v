`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/21/2025 09:36:39 AM
// Design Name: 
// Module Name: top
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


module top(
    input [15:0] sw,
    output [15:0] led,
    input btnL,
    input btnU,
    input btnD,
    input btnR,
    input btnC
);
    wire [3:0] ans;
    wire [3:0] brute;
    //mux
    assign brute[0] = btnL;
    assign brute[1] = btnU;
    //de-mux
    assign brute[2] = btnD;
    assign brute[3] = btnR;
    
    mux first(
        .A(sw[3:0]),
        .B(sw[7:4]),
        .C(sw[11:8]),
        .D(sw[15:12]),
        .Sel(brute[1:0]),
        .enable(btnC),
        .Y(ans)
   );
        
   demux second(
        .In(ans),
        .Sel(brute[3:2]),
        .Y1(led[3:0]),
        .Y2(led[7:4]),
        .Y3(led[11:8]),
        .Y4(led[15:12]),
        .enable(btnC)
    );
    
    
endmodule
