localparam [1:0]
    VADD_OP  = 2'b00,
    VMULT_OP = 2'b01;

// ALU operation codes
localparam [4:0]
    ALU_ADD    = 5'd0,  // Addition
    ALU_SUB    = 5'd1,  // Subtraction
    ALU_SLL    = 5'd2,  // Shift left logical
    ALU_SLT    = 5'd3,  // Set less than (signed)
    ALU_SLTU   = 5'd4,  // Set less than (unsigned)
    ALU_XOR    = 5'd5,  // XOR
    ALU_SRL    = 5'd6,  // Shift right logical
    ALU_SRA    = 5'd7,  // Shift right arithmetic
    ALU_OR     = 5'd8,  // OR
    ALU_AND    = 5'd9,  // AND
    ALU_MUL    = 5'd10,  // Multiplication (signed x signed)
    ALU_MULH   = 5'd11,  // High bits of signed x signed multiplication
    ALU_MULHU  = 5'd12, // High bits of unsigned x unsigned multiplication
    ALU_MULHSU = 5'd13, // High bits of signed x unsigned multiplication
    ALU_MULU  = 5'd14, // High bits of signed x unsigned multiplication
    ALU_DIV    = 5'd15,  // Division (signed x signed)
    ALU_DIVU   = 5'd16,  // Division (unsigned x unsigned)
    ALU_REM    = 5'd17, // Remainder (signed x signed)
    ALU_REMU   = 5'd18, // Remainder (unsigned x unsigned)
    ALU_BEQ    = 5'd19, // Branch if equal
    ALU_BNE    = 5'd20, // Branch if not equal
    ALU_BLT    = 5'd21, // Branch if less than (signed)
    ALU_BGE    = 5'd22, // Branch if greater than or equal (signed)
    ALU_BLTU   = 5'd23, // Branch if less than (unsigned)
    ALU_BGEU   = 5'd24; // Branch if greater than or equal (unsigned)

localparam [5:0]
    ALU_VADD   = 5'd0; // Vector addition
