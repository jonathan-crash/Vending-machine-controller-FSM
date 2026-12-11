`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/18/2026 11:32:45 PM
// Design Name: 
// Module Name: timer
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

module Timer(
    input clk,
    input reset,
    input clk_en,
    input green,
    output reg next
);

    reg [1:0] state, next_state;

    parameter G1 = 2'b00,
              G2 = 2'b01,
              G3 = 2'b10,
              G4 = 2'b11;

    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= G1;
        else if (clk_en)
            state <= next_state;
    end

    always @(*) begin
        case (state)
            G1: begin
                if (green)
                    next_state = G2;
                else
                    next_state = G1;
            end
            G2: begin
                if (green)
                    next_state = G3;
                else
                    next_state = G1;
            end
            G3: begin
                if (green)
                    next_state = G4;
                else
                    next_state = G1;
            end
            G4: begin
                next_state = G1;
            end
            default: begin
                next_state = G1;
            end
        endcase
    end

    always @(*) begin
        if ((green && state == G4) || (!green && state == G1))
            next = 1'b1;
        else
            next = 1'b0;
    end

endmodule