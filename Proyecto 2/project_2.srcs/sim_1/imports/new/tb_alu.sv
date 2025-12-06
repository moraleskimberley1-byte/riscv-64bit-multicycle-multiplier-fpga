`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/09/2025 07:17:55 PM
// Design Name: 
// Module Name: tb_alu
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

module tb_alu( );
`include "constants.vh"
    localparam VLEN = 128;
    logic [VLEN-1:0] vs1;
    logic [VLEN-1:0] vs2;
    logic [63:0] scalar;
    logic [2:0] sew;
    logic [3:0] op;
    logic b_sel; // use scalar (1) or vs2 (0)
    logic [VLEN-1:0] vd;
    logic [VLEN-1:0] expected;
    
    aluv #(VLEN) DUT (
        .vs1(vs1),
        .vs2(vs2),
        .scalar(scalar),
        .sew(sew),
        .op(op),
        .b_sel(b_sel),
        .out(vd)
    );
    
    initial begin
    
    //mult
        sew = 0;
        scalar = {8{8'h02}};
        vs1 = {16{8'h03}};
        expected = {16{8'h06}};
        b_sel =1;
        op = VMULT_OP;
                
        #10; // Wait for 10 time units
        $display("res %h", vd);
        if (vd !== expected)begin
            $error("expected %h, got %h", expected, vd);
        end
        
        sew = 1;
        scalar = {8{8'h02}};
        vs1 = {16{8'h03}};
        vs2 ={16{8'h02}};
        expected = {8{16'hc06}};
        b_sel =0;
        op = VMULT_OP;

                
        #10; // Wait for 10 time units
        $display("res %h", vd);
        if (vd !== expected)begin
            $error("expected %h, got %h", expected, vd);
        end
 
 //ADD
        op = VADD_OP;
        sew = 0;
        scalar = 128'h0123456789abcdef;
        vs1 = 64'h0000000000000000;
        expected = {16{8'hef}};
        b_sel =1;
                
        #10; // Wait for 10 time units
        $display("res %h", vd);
        if (vd !== expected)begin
            $error("expected %h, got %h", expected, vd);
        end
        
        sew = 1;
        expected = {8{16'hcdef}};
                
        #10; // Wait for 10 time units
        $display("res %h", vd);
        if (vd !== expected)begin
            $error("expected %h, got %h", expected, vd);
        end
        
        sew = 2;
        expected = {4{32'h89abcdef}};
                
        #10; // Wait for 10 time units
        $display("res %h", vd);
        if (vd !== expected)begin
            $error("expected %h, got %h", expected, vd);
        end
        sew = 3;
        expected = {scalar,scalar};
                
        #10; // Wait for 10 time units
        $display("res %h", vd);
        if (vd !== expected)begin
            $error("expected %h, got %h", expected, vd);
        end
        
        sew = 1;
        scalar = 64'h0123456789abcdff;
        vs1 = {8{16'h1201}};
        expected = {8{16'he000}};
                
        #10; // Wait for 10 time units
        $display("res %h", vd);
        if (vd !== expected)begin
            $error("expected %h, got %h", expected, vd);
        end   
    $finish;
    end
endmodule
