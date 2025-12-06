`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/11/2025 06:12:18 PM
// Design Name: 
// Module Name: fifo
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


module fifo #
(
    parameter DATA_WIDTH = 64,
    parameter FIFO_DEPTH = 32,
    parameter RAM_PERFORMANCE = "LOW_LATENCY",
    parameter INIT_FILE = ""
)(
    input wire clk,
    input wire rst,
    
    // Write interface
    input wire [DATA_WIDTH-1:0] din,
    input wire wr_en,
    
    // Read interface
    output wire [DATA_WIDTH-1:0] dout,
    input wire rd_en,
    
    // Status flags
    output wire full,
    output wire empty,
    output wire almost_full,
    output wire almost_empty,
    output wire [7:0] count
);

    // Calculate address width
    localparam ADDR_WIDTH = clogb2(FIFO_DEPTH-1);
    
    // Pointer registers
    reg [ADDR_WIDTH:0] wr_ptr = 0;  // Extra bit for full/empty detection
    reg [ADDR_WIDTH:0] rd_ptr = 0;
    reg [7:0] count_reg = 8'b0;

    
    // Internal signals
    wire [ADDR_WIDTH-1:0] wr_addr;
    wire [ADDR_WIDTH-1:0] rd_addr;
    wire fifo_we;
    wire fifo_re;
    
    // Status signals
    assign empty = (wr_ptr == rd_ptr);
    assign full = (wr_ptr[ADDR_WIDTH-1:0] == rd_ptr[ADDR_WIDTH-1:0]) && 
                 (wr_ptr[ADDR_WIDTH] != rd_ptr[ADDR_WIDTH]);
    
    // Almost full/empty thresholds (configurable)
    assign almost_full = (count >= (FIFO_DEPTH - FIFO_DEPTH/4));
    assign almost_empty = (count <= FIFO_DEPTH/4);
    

    // Address conversion (ignore MSB for memory addressing)
    assign wr_addr = wr_ptr[ADDR_WIDTH-1:0];
    assign rd_addr = rd_ptr[ADDR_WIDTH-1:0];
    
    // Write and read enables
    assign fifo_we = wr_en && !full;
    assign fifo_re = rd_en && !empty;
    
    // True dual-port BRAM instance
    bram_tdp_xilinx #(
        .RAM_WIDTH(DATA_WIDTH),
        .RAM_DEPTH(FIFO_DEPTH),
        .RAM_PERFORMANCE(RAM_PERFORMANCE),
        .INIT_FILE(INIT_FILE)
    ) bram_inst (
        // Port A (write port)
        .addra(wr_addr),
        .dina(din),
        .clka(clk),
        .wea(fifo_we),
        .ena(1'b1),  // Always enabled
        .rsta(rst),
        .regcea(1'b0), // No output register for write port
        .douta(),      // Not used for write port
        
        // Port B (read port)
        .addrb(rd_addr),
        .dinb({DATA_WIDTH{1'b0}}), // Not used for read port
        .web(1'b0),    // Never write on port B
        .enb(!empty),  // Only enable when not empty
        .rstb(rst),
        .regceb(1'b1), // Use output register for read port
        .doutb(dout)
    );
    
    // Pointer update logic
    always @(posedge clk) begin
        if (rst) begin
            wr_ptr <= 0;
            rd_ptr <= 0;
        end else begin
            // Update write pointer
            if (fifo_we)
                wr_ptr <= wr_ptr + 1;
                
            // Update read pointer
            if (fifo_re)
                rd_ptr <= rd_ptr + 1;
        end
    end

    
    always @(posedge clk) begin
        if (rst) begin
            count_reg <= 8'b0;
        end else begin
            case ({fifo_we, fifo_re})
                2'b01: count_reg <= count_reg - 8'b1; // Read only
                2'b10: count_reg <= count_reg + 8'b1; // Write only
                default: count_reg <= count_reg;   // No change or both
            endcase
        end
    end
    
    assign count = count_reg;
    
    // Function to calculate address width
    function integer clogb2;
        input integer depth;
        for (clogb2=0; depth>0; clogb2=clogb2+1)
            depth = depth >> 1;
    endfunction
    
endmodule
