

// Testbench for 16-bit ALU
`timescale 1ns/1ps


module tb_alu_16bit;

    reg  [15:0] A;
    reg  [15:0] B;
    reg  [3:0]  ALU_Sel;

    wire [15:0] Y;
    wire Z, N, C, V;

    // Instantiate the ALU
    ALU_16bit dut (
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .Y(Y),
        .Z(Z),
        .N(N),
        .C(C),
        .V(V)
    );

    // Waveform dump
    initial begin
        $dumpfile("alu_16bit.vcd");
        $dumpvars(0, tb_alu_16bit);
    end

    // Test sequence. Applies test vectors SEQUENTIALLY.
    initial begin
       
        $display(" 16-bit ALU Testbench Started ");

        // ---------------- ADD ----------------
        A = 16'd100;
        B = 16'd50;
        ALU_Sel = 4'b0000; #10;
        $display("ADD  : %d + %d = %d | C=%b V=%b", A, B, Y, C, V);

        // ---------------- SUB ----------------
        ALU_Sel = 4'b0001; #10;
        $display("SUB  : %d - %d = %d | C=%b V=%b", A, B, Y, C, V);

        // ---------------- AND ----------------
        ALU_Sel = 4'b0010; #10;
        $display("AND  : %h & %h = %h", A, B, Y);

        // ---------------- OR ----------------
        ALU_Sel = 4'b0011; #10;
        $display("OR   : %h | %h = %h", A, B, Y);

        // ---------------- XOR ----------------
        ALU_Sel = 4'b0100; #10;
        $display("XOR  : %h ^ %h = %h", A, B, Y);

        // ---------------- SHIFT LEFT ----------------
        ALU_Sel = 4'b0101; #10;
        $display("SHL  : %h << 1 = %h", A, Y);

        // ---------------- SHIFT RIGHT ----------------
        ALU_Sel = 4'b0110; #10;
        $display("SHR  : %h >> 1 = %h", A, Y);

        // ---------------- SLT ----------------
        A = -16'sd5;
        B =  16'sd3;
        ALU_Sel = 4'b0111; #10;
        $display("SLT  : (%d < %d) = %d", $signed(A), $signed(B), Y);

        // ---------------- MULTIPLY ----------------
        A = 16'd12;
        B = 16'd4;
        ALU_Sel = 4'b1000; #10;
        $display("MUL  : %d * %d = %d", A, B, Y);

        // ---------------- ARITH SHIFT RIGHT ----------------
        A = -16'sd16;
        ALU_Sel = 4'b1001; #10;
        $display("ASR  : %d >>> 1 = %d", $signed(A), $signed(Y));

        // ---------------- SIGNED GREATER THAN ----------------
        A = 16'sd7;
        B = 16'sd2;
        ALU_Sel = 4'b1010; #10;
        $display("SGT  : (%d > %d) = %d", $signed(A), $signed(B), Y);

        // ---------------- EQUAL ----------------
        A = 16'd25;
        B = 16'd25;
        ALU_Sel = 4'b1011; #10;
        $display("EQ   : (%d == %d) = %d", A, B, Y);

        // ---------------- NOT EQUAL ----------------
        ALU_Sel = 4'b1100; #10;
        $display("NEQ  : (%d != %d) = %d", A, B, Y);

        // ---------------- OVERFLOW TEST ----------------
        A = 16'sh7FFF;
        B = 16'sd1;
        ALU_Sel = 4'b0000; #10;
        $display("OVF  : %d + %d = %d | V=%b",
                  $signed(A), $signed(B), $signed(Y), V);

        $display("==============================================");
        $display(" TEST COMPLETED SUCCESSFULLY ");
        $display("==============================================");

        $stop;
    end

endmodule
