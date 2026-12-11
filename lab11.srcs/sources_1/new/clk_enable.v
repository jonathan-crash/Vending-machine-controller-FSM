`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/19/2026 01:32:42 PM
// Design Name: 
// Module Name: clk_enable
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

module clk_enable(
    input clk,
    input rst,
    output reg clk_en
);

    reg [26:0] count;

    always @(posedge clk) begin
        if (rst) begin
            count <= 0;
            clk_en <= 0;
        end else if (count == 100_000_000 - 1) begin
            count <= 0;
            clk_en <= 1;
        end else begin
            count <= count + 1;
            clk_en <= 0;
        end
    end

endmodule
