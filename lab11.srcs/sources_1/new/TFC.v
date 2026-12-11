`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/18/2026 11:57:33 PM
// Design Name: 
// Module Name: TLC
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
module TrafficLightController(
    input clk,
    input reset,
    output green,
    output next,
    output [5:0] lights,
    output clk_dla
);

    wire clk_en;
    wire next_wire;
    wire green_wire;

    clk_enable_1khz clk_div(
        .clk(clk),
        .rst(reset),
        .clk_en(clk_en)
    );

    Timer timer0(
        .clk(clk),
        .reset(reset),
        .clk_en(clk_en),
        .green(green_wire),
        .next(next_wire)
    );

    LightController lc0(
        .clk(clk),
        .reset(reset),
        .clk_en(clk_en),
        .next(next_wire),
        .green(green_wire),
        .lights(lights)
    );

    assign next = next_wire;
    assign green = green_wire;
    assign clk_dla= clk_en;

endmodule