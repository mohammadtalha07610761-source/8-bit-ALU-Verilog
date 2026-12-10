`timescale 1ns/1ps

module alu_tb;

// Declare inputs
reg [7:0] A;
reg [7:0] B;
reg [3:0] ALU_Sel;

// Declare output
wire [7:0] ALU_Result;

// Connect ALU design
alu uut (
    .A(A),
    .B(B),
    .ALU_Sel(ALU_Sel),
    .ALU_Result(ALU_Result)
);
    
// Apply test inputs
initial begin
    //generate waveform
    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);
    // Display simulation results
    $monitor("Time=%0t | A=%d | B=%d | Opcode=%b | Result=%d",
             $time, A, B, ALU_Sel, ALU_Result);

    // Addition
    A = 8'd20;
    B = 8'd4;
    ALU_Sel = 4'b0000;
    expected= 8'd
    #10;

    // Subtraction
    ALU_Sel = 4'b0001;
    #10;

    // Multiplication
    ALU_Sel = 4'b0010;
    #10;

    // Division
    ALU_Sel = 4'b0011;
    #10;

    // Shift Left
    ALU_Sel = 4'b0100;
    #10;

    // Shift Right
    ALU_Sel = 4'b0101;
    #10;

    // Rotate Left
    ALU_Sel = 4'b0110;
    #10;

    // Rotate Right
    ALU_Sel = 4'b0111;
    #10;

    // AND
    ALU_Sel = 4'b1000;
    #10;

    // OR
    ALU_Sel = 4'b1001;
    #10;

    // XOR
    ALU_Sel = 4'b1010;
    #10;

    // NOR
    ALU_Sel = 4'b1011;
    #10;

    // NAND
    ALU_Sel = 4'b1100;
    #10;

    // XNOR
    ALU_Sel = 4'b1101;
    #10;

    // Greater Than
    ALU_Sel = 4'b1110;
    #10;

    // Equal Comparison
    B = 8'd20;
    ALU_Sel = 4'b1111;
    #10;

    $finish;
end
  
endmodule
