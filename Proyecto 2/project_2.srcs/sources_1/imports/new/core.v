`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/17/2025 05:19:55 PM
// Design Name: 
// Module Name: core
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 5-stage RISC-V Core with Hazard Detection and Forwarding
//              Modified to support AXI Stream interface
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//////////////////////////////////////////////////////////////////////////////////

module core #(
    parameter AXIS_TDATA_WIDTH = 64,
    parameter VLEN = 64
)(
    input  clk,
    input  rstn,

    // FIFO Interface (replaces AXI Stream)
    // Input FIFO (from myip)
    input wire [AXIS_TDATA_WIDTH-1:0] fifo_input_data,
    input wire fifo_input_valid,
    output wire input_rd,
    
    // Output FIFO (to myip)
    output wire [AXIS_TDATA_WIDTH-1:0] fifo_output_data,
    output wire output_wr,
    input wire fifo_full,
    input wire fifo_in_empty
);

    // ==============================================
    // IF Stage Signals
    // ==============================================
    reg  [31:0] pc = 32'h00000000;    // Program Counter
    wire [31:0] pc_next;
    wire [31:0] pc_target;
    wire [31:0] pc_plus4;
    wire        pc_sel;
    wire        pc_write;             // Hazard detection control
    
    // Instruction Memory
    wire [31:0] instr;
    wire [31:0] instr_id;
    
    assign pc_plus4 = pc + 4;
    assign pc_next = pc_sel ? pc_target : pc_plus4;

    // ==============================================
    // IF/ID Pipeline Register Signals
    // ==============================================
    wire [31:0] pc_d;
    wire        if_id_write, if_id_flush;          // Hazard detection control
    
    // ==============================================
    // ID Stage Signals
    // ==============================================
    wire [4:0]  s1, s2, rd;
    wire [63:0] imm;
    wire [4:0]  ALU_op;
    wire [1:0]  ALU_vop;
    wire        ren1_x, ren2_x;
    
    // Register File
    wire [63:0] rs1_data, rs2_data;
    wire [VLEN-1:0] vs1_data, vs2_data; // Vector registers
    
    // Control Signals
    wire        alu_src;
    wire        mem_read, mem_write;
    wire        mem_to_reg, reg_write;
    wire        branch;
    wire        is_vector_op;
    wire        use_rs2_aluv;

    // Hazard Detection
    wire        id_ex_flush; // Control signals for flushing pipeline registers
    wire        pc_write_raw;
    wire        if_id_write_raw;
    wire        id_ex_flush_raw;
    wire        if_id_flush_raw;
    wire        id_ex_enable;

    // ==============================================
    // ID/EX Pipeline Register Signals
    // ==============================================
    wire [4:0]  s1_ex, s2_ex;
    wire [4:0]  rd_ex;
    wire        alu_src_ex;
    wire [4:0]  ALU_op_ex;
    wire [1:0]  ALU_vop_ex;
    wire [63:0] imm_ex;
    wire [31:0] pc_d_ex;
    wire        mem_read_ex, mem_write_ex;
    wire        mem_to_reg_ex, reg_write_ex;
    wire        branch_ex;
    wire        is_vector_op_ex;
    wire        use_rs2_aluv_ex;


    // ==============================================
    // EX Stage Signals
    // ==============================================
    wire [63:0] alu_result;
    wire [VLEN-1:0] alu_vresult;
    wire        alu_zero, branch_taken;
    wire        alu_overflow;
    wire        alu_mul_busy;
    wire [31:0] pc_target_ex;
    
    // Forwarding Signals
    wire [1:0]  forward_rs1, forward_rs2;
    wire [63:0] rs1_data_fwd, rs2_data_fwd;
    wire [VLEN-1:0] vs1_data_fwd, vs2_data_fwd;

    // ==============================================
    // EX/MEM Pipeline Register Signals
    // ==============================================
    wire [4:0]  rd_mem;
    wire [63:0] rs2_data_mem;
    wire [63:0] alu_result_mem;
    wire [VLEN-1:0] alu_vresult_mem;
    wire [VLEN-1:0] vs2_data_mem;
    wire        branch_taken_mem;
    wire        branch_mem;
    wire        mem_read_mem, mem_write_mem;
    wire        mem_to_reg_mem, reg_write_mem;
    wire        is_vector_op_mem;

    // ==============================================
    // MEM Stage Signals
    // ==============================================
    wire [63:0] mem_data_out;
    wire [VLEN-1:0] mem_data_out_v;
    wire [63:0] mem_data_map;
    wire [VLEN-1:0] mem_data_map_v;
    
    // Memory access control signals
    wire mem_axi_read = mem_read_mem && alu_result_mem[31];
    wire mem_axi_write = mem_write_mem && alu_result_mem[31];
    
    // FIFO Interface assignments
    assign input_rd = mem_axi_read;
    assign fifo_output_data = is_vector_op_mem? vs2_data_mem : rs2_data_mem;
    assign output_wr = mem_axi_write && ~alu_result_mem[0];


    // ==============================================
    // MEM/WB Pipeline Register Signals
    // ==============================================
    wire [4:0]  rd_wb;
    wire        mem_to_reg_wb, reg_write_wb;
    wire [63:0] alu_result_wb;
    wire [VLEN-1:0] alu_vresult_wb;
    wire        is_vector_op_wb;

    // ==============================================
    // WB Stage Signals
    // ==============================================
    wire [63:0] wdata_reg;
    wire [VLEN-1:0] wdata_reg_v;

    reg data_seen = 1'b0; // Flag to track if data has been seen
    always @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            data_seen <= 1'b0;
        end else if (!fifo_in_empty) begin
            data_seen <= 1'b1; 
        end
    end

    // ==============================================
    // IF Stage Logic
    // ==============================================
    always @(posedge clk or negedge rstn) begin
        if (!rstn)
            pc <= 32'h00000000;
        else if (pc_write && data_seen)  // Hazard detection control
            pc <= pc_next;
    end

    bram_sp_xilinx #(
        .INIT_FILE("test_init.mem")
    ) instr_mem (
        .addra(pc[31:2]),
        .dina(32'b0),
        .clka(clk),
        .wea(1'b0),
        .ena(if_id_write), // Only read when IF/ID is not frozen
        .rsta(!rstn),
        .regcea(1'b0),
        .douta(instr)
    );

    // ==============================================
    // IF/ID Pipeline Register
    // ==============================================
    pipeline_register #(
        .WIDTH(32)
    ) if_id_reg (
        .clk(clk),
        .rstn(rstn),
        .enable(if_id_write),
        .flush(if_id_flush),
        .din(pc),
        .dout(pc_d)
    );

    assign instr_id = (if_id_flush || instr === 32'bx) ? 32'b0 : instr;

    // ==============================================
    // ID Stage Logic
    // ==============================================
    ControlUnit control_unit (
        .instruction(instr_id),
        .s1(s1),
        .s2(s2),
        .d(rd),
        .ALU_op(ALU_op),
        .ALU_vop(ALU_vop),
        .ren1_x(ren1_x),
        .ren2_x(ren2_x),
        .imm(imm),
        .alu_src(alu_src),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .mem_to_reg(mem_to_reg),
        .reg_write(reg_write),
        .branch(branch),
        .is_vector_op(is_vector_op),
        .use_rs2_aluv(use_rs2_aluv)
    );

    reg_file #(
        .RAM_PERFORMANCE("LOW_LATENCY"),
        .RAM_WIDTH(64),
        .RAM_DEPTH(32)
    ) reg_file_x (
        .waddr(rd_wb),
        .raddr1(s1),
        .raddr2(s2),
        .wdata(wdata_reg),
        .clk(clk),
        .we(reg_write_wb && !is_vector_op_wb), // Write only if not a vector operation
        .ena(ren1_x),
        .enb(ren2_x),
        .rst(!rstn),
        .regce(1'b0),
        .rdata1(rs1_data),
        .rdata2(rs2_data)
    );

    reg_file #(
        .RAM_PERFORMANCE("LOW_LATENCY"),
        .RAM_WIDTH(VLEN),
        .RAM_DEPTH(32),
        .RAM_TYPE("ultra")
    ) reg_file_v (
        .waddr(rd_wb),
        .raddr1(s1),
        .raddr2(s2),
        .wdata(wdata_reg_v),
        .clk(clk),
        .we(reg_write_wb && is_vector_op_wb), // Write only if a vector operation
        .ena(ren1_x && is_vector_op), // Enable read for vector operations
        .enb(ren2_x && is_vector_op),
        .rst(!rstn),
        .regce(1'b0),
        .rdata1(vs1_data),
        .rdata2(vs2_data)
    );

    hazard_detection_unit hdu (
        .id_rs1(s1),
        .id_rs2(s2),
        .ex_rd(rd_ex),
        .ex_mem_read(mem_read_ex),
        .ex_branch(branch_ex),
        .id_branch(branch),
        .pc_write(pc_write_raw),
        .mem_axi_read(mem_axi_read),
        .mem_axi_write(mem_axi_write),
        .fifo_full(fifo_full),
        .axi_data_valid(fifo_input_valid), // Now using FIFO valid signal
        .if_id_write(if_id_write_raw),
        .id_ex_flush(id_ex_flush_raw),
        .if_id_flush(if_id_flush_raw)
    );

    wire mul_stall;
    assign mul_stall = alu_mul_busy;
    wire branch_force = branch_mem & branch_taken_mem;
    assign pc_write = (pc_write_raw && ~mul_stall) || branch_force;
    assign if_id_write = if_id_write_raw && ~mul_stall;
    assign id_ex_flush = id_ex_flush_raw;
    assign if_id_flush = if_id_flush_raw;
    assign id_ex_enable = ~mul_stall;

    // ==============================================
    // ID/EX Pipeline Register
    // ==============================================
    pipeline_register #(
        .WIDTH(126)
    ) id_ex_reg (
        .clk(clk),
        .rstn(rstn),
        .enable(id_ex_enable),
        .flush(id_ex_flush),
        .din({
            s1,
            s2,
            rd,
            alu_src,
            ALU_op,
            ALU_vop,
            imm,
            pc_d,
            mem_read,
            mem_write,
            mem_to_reg,
            reg_write,
            branch,
            is_vector_op,
            use_rs2_aluv
        }),
        .dout({
            s1_ex,
            s2_ex,
            rd_ex,
            alu_src_ex,
            ALU_op_ex,
            ALU_vop_ex,
            imm_ex,
            pc_d_ex,
            mem_read_ex,
            mem_write_ex,
            mem_to_reg_ex,
            reg_write_ex,
            branch_ex,
            is_vector_op_ex,
            use_rs2_aluv_ex
        })
    );

    // ==============================================
    // EX Stage Logic
    // ==============================================
    assign pc_target_ex = pc_d_ex + imm_ex;

    forwarding_unit fwd_unit (
        .ex_mem_regwrite(reg_write_mem),
        .ex_mem_rd(rd_mem),
        .id_ex_rs1(s1_ex),
        .id_ex_rs2(s2_ex),
        .mem_wb_regwrite(reg_write_wb),
        .mem_wb_rd(rd_wb),
        .forward_rs1(forward_rs1),
        .forward_rs2(forward_rs2)
    );

    assign rs1_data_fwd = 
        (forward_rs1 == 2'b00) ? rs1_data :
        (forward_rs1 == 2'b01) ? wdata_reg :
        (forward_rs1 == 2'b10) ? alu_result_mem :
        64'b0;

    assign rs2_data_fwd = 
        (forward_rs2 == 2'b00) ? rs2_data :
        (forward_rs2 == 2'b01) ? wdata_reg :
        (forward_rs2 == 2'b10) ? alu_result_mem:
        64'b0;

    //todo fix wdata and alu result
    assign vs1_data_fwd = 
        (forward_rs1 == 2'b00) ? vs1_data :
        (forward_rs1 == 2'b01) ? wdata_reg_v :
        (forward_rs1 == 2'b10) ? alu_vresult_mem :
        {VLEN{1'b0}};

    assign vs2_data_fwd =
        (forward_rs2 == 2'b00) ? vs2_data :
        (forward_rs2 == 2'b01) ? wdata_reg_v :
        (forward_rs2 == 2'b10) ? alu_vresult_mem :
        {VLEN{1'b0}};

    alu alu_inst (
        .clk(clk),
        .rstn(rstn),
        .a(rs1_data_fwd),
        .b(alu_src_ex ? imm_ex : rs2_data_fwd),
        .alu_op(ALU_op_ex),
        .result(alu_result),
        .zero(alu_zero),
        .overflow(alu_overflow),
        .branch_taken(branch_taken),
        .mul_busy(alu_mul_busy)
    );

    wire b_sel = 1'b1;

//todo
    aluv #(
        .VLEN(VLEN)
    ) alu_v (
        .vs1(vs1_data_fwd),
        .vs2(vs2_data_fwd),
        .scalar(b_sel ? imm_ex[63:0] : 64'b0),
        .sew(3'b0),
        .op(ALU_vop_ex),
        .b_sel(b_sel),
        .out(alu_vresult),
        .use_rs2_aluv(use_rs2_aluv_ex)
    );

    // ==============================================
    // EX/MEM Pipeline Register
    // ==============================================
    localparam integer EX_MEM_WIDTH = 172 + VLEN;
    wire [EX_MEM_WIDTH-1:0] ex_mem_bus = {
        rd_ex,
        rs2_data_fwd,
        alu_result,
        alu_vresult,
        branch_taken,
        branch_ex,
        mem_read_ex,
        mem_write_ex,
        mem_to_reg_ex,
        reg_write_ex,
        pc_target_ex,
        is_vector_op_ex
    };
    wire [EX_MEM_WIDTH-1:0] ex_mem_bus_mux = mul_stall ? {EX_MEM_WIDTH{1'b0}} : ex_mem_bus;
    wire [VLEN-1:0] ex_mem_vs2_bus = mul_stall ? {VLEN{1'b0}} : vs2_data_fwd;

    pipeline_register #(
        .WIDTH(EX_MEM_WIDTH)
    ) ex_mem_reg (
        .clk(clk),
        .rstn(rstn),
        .enable(1'b1),
        .flush(1'b0),
        .din(ex_mem_bus_mux),
        .dout({
            rd_mem,
            rs2_data_mem,
            alu_result_mem,
            alu_vresult_mem,
            branch_taken_mem,
            branch_mem,
            mem_read_mem,
            mem_write_mem,
            mem_to_reg_mem,
            reg_write_mem,
            pc_target,
            is_vector_op_mem
        })
    );

    pipeline_register #(
        .WIDTH(VLEN)
    ) ex_mem_reg_v (
        .clk(clk),
        .rstn(rstn),
        .enable(1'b1),
        .flush(1'b0),
        .din(ex_mem_vs2_bus),
        .dout({
            vs2_data_mem
        })
    );

    // ==============================================
    // MEM Stage Logic
    // ==============================================
    assign pc_sel = branch_force;

    bram_sp_xilinx #(
        .RAM_PERFORMANCE("LOW_LATENCY"),
        .RAM_WIDTH(64),
        .RAM_DEPTH(1024)
    ) data_mem (
        .addra(alu_result_mem[30:2]),
        .dina(rs2_data_mem),
        .clka(clk),
        .wea(mem_write_mem && !alu_result_mem[31] && !is_vector_op_mem), // Only write to BRAM for non-AXI addresses
        .ena((mem_write_mem | mem_read_mem) & ~alu_result_mem[31] && !is_vector_op_mem), // Ensure we only access memory when needed
        .rsta(!rstn),
        .regcea(1'b0),
        .douta(mem_data_out_v)
    );

    bram_sp_xilinx #(
        .RAM_PERFORMANCE("LOW_LATENCY"),
        .RAM_WIDTH(VLEN),
        .RAM_DEPTH(64),
        .RAM_TYPE("ultra")
    ) data_mem_v (
        .addra(alu_result_mem[30:2]),
        .dina(vs2_data_mem),
        .clka(clk),
        .wea(mem_write_mem && !alu_result_mem[31] && is_vector_op_mem), // Only write to BRAM for non-AXI addresses
        .ena((mem_write_mem | mem_read_mem) & ~alu_result_mem[31] && is_vector_op_mem), // Ensure we only access memory when needed
        .rsta(!rstn),
        .regcea(1'b0),
        .douta(mem_data_out)
    );

    reg mem_map_read;


    // AXI Stream Interface Handling
    always @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            mem_map_read <= 1'b0;
        end else begin
            mem_map_read <= mem_axi_read;
        end
    end

    // Memory mapping - if address has MSB set (bit 31), use FIFO interface
    assign mem_data_map = mem_map_read ? fifo_input_data : mem_data_out;
    assign mem_data_map_v = mem_map_read ? fifo_input_data : mem_data_out_v;

    // ==============================================
    // MEM/WB Pipeline Register
    // ==============================================
    pipeline_register #(
        .WIDTH(72)
    ) mem_wb_reg (
        .clk(clk),
        .rstn(rstn),
        .enable(1'b1),
        .flush(1'b0),
        .din({
            rd_mem,
            mem_to_reg_mem,
            reg_write_mem,
            alu_result_mem,
            is_vector_op_mem
        }),
        .dout({
            rd_wb,
            mem_to_reg_wb,
            reg_write_wb,
            alu_result_wb,
            is_vector_op_wb
        })
    );

    pipeline_register #(
        .WIDTH(VLEN)
    ) mem_wb_reg_v (
        .clk(clk),
        .rstn(rstn),
        .enable(1'b1),
        .flush(1'b0),
        .din({
            alu_vresult_mem
        }),
        .dout({
            alu_vresult_wb
        })
    );

    // ==============================================
    // WB Stage Logic
    // ==============================================
    assign wdata_reg = mem_to_reg_wb ? mem_data_map : alu_result_wb;
    assign wdata_reg_v = mem_to_reg_wb ? mem_data_map_v : alu_vresult_wb;

endmodule
