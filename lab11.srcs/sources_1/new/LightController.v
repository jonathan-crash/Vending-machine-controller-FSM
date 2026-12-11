`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/18/2026 11:35:57 PM
// Design Name: 
// Module Name: LightController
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


module LightController(
    input clk,
    input reset,
    input clk_en,
    input next,
    output reg green,
    output reg [5:0] lights
);

    reg [1:0] state, next_state;

    parameter GR = 2'b00,
              YR = 2'b01,
              RG = 2'b10,
              RY = 2'b11;

    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= GR;
        else if (clk_en)
            state <= next_state;
    end

    always @(*) begin
        case (state)
            GR: begin
                if (next)
                    next_state = YR;
                else
                    next_state = GR;
            end
            YR: begin
                if (next)
                    next_state = RG;
                else
                    next_state = YR;
            end
            RG: begin
                if (next)
                    next_state = RY;
                else
                    next_state = RG;
            end
            RY: begin
                if (next)
                    next_state = GR;
                else
                    next_state = RY;
            end
            default: begin
                next_state = GR;
            end
        endcase
    end

    always @(*) begin
        case (state)
            GR: begin
                green = 1'b1;
                lights = 6'b100001;
            end
            YR: begin
                green = 1'b0;
                lights = 6'b010001;
            end
            RG: begin
                green = 1'b1;
                lights = 6'b001100;
            end
            RY: begin
                green = 1'b0;
                lights = 6'b001010;
            end
            default: begin
                green = 1'b1;
                lights = 6'b100001;
            end
        endcase
    end

endmodule
