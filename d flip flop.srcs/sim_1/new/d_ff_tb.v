`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.06.2026 17:55:08
// Design Name: 
// Module Name: d_ff_tb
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


module d_ff_tb(

    );
    reg clk,rst,d;
    wire q;
    
    d_ff dut(clk,rst,d,q);
    
    initial
    begin
    clk = 0;
    end
    
    always #5 clk = ~clk; // clk generator
    initial
    begin
    $monitor("clk is %b,rst is %b,d is %b,q is %b",clk,rst,d,q);
    
    rst = 1;
    d = 0;
    #10;
    rst = 0;
    #10;
    d = 1;
    #10;
    d = 0;
    #10;
    d = 1;
    
    #20;
    $finish;
    end
    
    
endmodule
