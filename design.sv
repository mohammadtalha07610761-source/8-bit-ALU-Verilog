
module alu (
    input [7:0] A,
    input [7:0] B,
    input [3:0] ALU_Sel,
    output reg [7:0] ALU_Result
);

always @(*) begin

    case (ALU_Sel)

        // Arithmetic Operations

        4'b0000: ALU_Result = A + B;  // Addition

        4'b0001: ALU_Result = A - B;  // Subtraction

        4'b0010: ALU_Result = A * B;  // Multiplication

        4'b0011: ALU_Result = A / B;  // Division

        // Shift Operations

        4'b0100: ALU_Result = A << 1; // Shift Left

        4'b0101: ALU_Result = A >> 1; // Shift Right

        // Rotate Operations

        4'b0110: ALU_Result = {A[6:0], A[7]}; // Rotate Left

        4'b0111: ALU_Result = {A[0], A[7:1]}; // Rotate Right

        // Logical Operations

        4'b1000: ALU_Result = A & B; // AND

        4'b1001: ALU_Result = A | B; // OR

        4'b1010: ALU_Result = A ^ B; // XOR

        4'b1011: ALU_Result = ~(A | B); // NOR

        4'b1100: ALU_Result = ~(A & B); // NAND

        4'b1101: ALU_Result = ~(A ^ B); // XNOR

        // Comparison Operations

        4'b1110: ALU_Result = (A > B) ? 8'd1 : 8'd0;

        4'b1111: ALU_Result = (A == B) ? 8'd1 : 8'd0;

        // Default Operation

        default: ALU_Result = 8'bxxxxxxxx;

    endcase

end

endmodule