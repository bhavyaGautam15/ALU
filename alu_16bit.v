
// 16-bit ALU module

module ALU_16bit (
    input  wire [15:0] A,        // Operand A
    input  wire [15:0] B,        // Operand B
    input  wire [3:0] ALU_Sel,  // Operation select
    output reg  [15:0] Y,        // ALU output
    output wire       Z,        // Zero bit
    output wire       N,        // Negative bit
    output wire       C,        // Carry / Borrow bit
    output wire       V         // Overflow bit
);

    // ------------------------------------------------
    // Parallel Arithmetic Logic
    // ------------------------------------------------
    wire [16:0] sum_ext  = {1'b0, A} + {1'b0, B};
    wire [16:0] diff_ext = {1'b0, A} - {1'b0, B};
    wire [15:0] add_res  = sum_ext[15:0];
    wire [15:0] sub_res  = diff_ext[15:0];
    wire [15:0] and_res  = A & B;
    wire [15:0] or_res   = A | B;
    wire [15:0] xor_res  = A ^ B;
    wire [15:0] shl_res  = A << 1;
    wire [15:0] shr_res  = A >> 1;
    wire [15:0] mul_res = A * B;   //multiply (low)
    wire [15:0] arith_rotate_right = $signed(A) >>> 1;  //arithmetic right shift 
    wire [15:0] slt_signed = ($signed(A) < $signed(B)) ? 16'b01 : 16'b00; //SLT signed 
    wire [15:0] sgt_signed = ($signed(A) > $signed(B)) ? 16'b01 : 16'b00; //SGT signed
    wire [15:0] eqality = (A==B) ? 16'b01 : 16'b00;
    wire [15:0] notequal = (A!=B) ? 16'b01 : 16'b00;

    // ------------------------------------------------
    // Output Selection (MUX)
    // ------------------------------------------------
    always @(*) begin
        case (ALU_Sel)
            4'b0000: Y = add_res;   // ADD
            4'b0001: Y = sub_res;   // SUB
            4'b0010: Y = and_res;   // AND
            4'b0011: Y = or_res;    // OR
            4'b0100: Y = xor_res;   // XOR
            4'b0101: Y = shl_res;   // SHIFT LEFT
            4'b0110: Y = shr_res;   // SHIFT RIGHT   // SIGNED LESS THAN
            4'b0111: Y = mul_res;   // MULTIPLY (low)
            4'b1000: Y = arith_rotate_right; //ARITHMETIC RIGHT SHIFT
            4'b1001: Y = slt_signed;
            4'b1010: Y = sgt_signed;
            4'b1011: Y = eqality;
            4'b1110: Y = notequal;
        default: Y = 16'b00;

        endcase
    end

    // ------------------------------------------------
    // Status Flags
    // ------------------------------------------------
    assign Z = (Y == 16'd0);     // Zero bit
    assign N = Y[15];            // Negative bit

    // Carry / Borrow
    assign C = (ALU_Sel == 4'b0000) ? sum_ext[15] :
               (ALU_Sel == 4'b0001) ? diff_ext[15] :
               1'b0;

    // Signed Overflow Detection
    assign V = (ALU_Sel == 4'b0000) ?
               (~(A[15] ^ B[15]) & (A[15] ^ Y[15])) :
               (ALU_Sel == 4'b0001) ?
               ((A[15] ^ B[15]) & (A[15] ^ Y[15])) :
               1'b0;

endmodule