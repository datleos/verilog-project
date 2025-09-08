`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/22/2025 10:59:41 PM
// Design Name: 
// Module Name: gray_counter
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


module gray_counter 
#(parameter N=4)
(
 input clk,reset,
 output [N-1:0] gray,
 output reg [N-1:0] binary
    );
 //output reg [N-1:0] binary;

always @(posedge clk) begin
 if(reset) begin
  binary<=0;
 end
 else begin
  binary<=binary+1;
 end
end
assign gray=(binary>>1)^binary;
endmodule
