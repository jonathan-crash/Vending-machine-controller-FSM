`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/18/2026 11:41:56 PM
// Design Name: 
// Module Name: tb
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

module tb;

    reg clk;
    reg clr;
    reg reset;

    wire green;
    wire next;
    wire [5:0] lights;

    TrafficLightController uut (
        .clk(clk),
        .clr(clr),
        .reset(reset),
        .green(green),
        .next(next),
        .lights(lights)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        reset = 1;

        #12;
        reset = 0;

        #200;
        $finish;
    end

endmodule

