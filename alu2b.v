module alu2b(
    input [1:0] A,B,
    input [2:0] opcode, 
    output reg [1:0] Y,
    output reg Carry_f,Borrow_f,Zero_f,Sign_f,overflow_f
);

always@(*) begin 

    {Carry_f,Borrow_f,Zero_f,Sign_f,overflow_f} = 0;

    case(opcode) 
    3'b000: begin
         {Carry_f,Y} = A + B;
         overflow_f = ((~(A[1]^B[1]))&(A[1]^Y[1]));
    end
    3'b001: begin 
         Y = A - B;
         if(A<B) Borrow_f = 1;
         overflow_f = ((A[1]^B[1])&(A[1]^Y[1]));
    end
    3'b010: Y = A & B;
    3'b011: Y = A | B;
    3'b100: Y = A ^ B;
    3'b101: Y = ~A;
    3'b110: Y = A << 1;
    3'b111: Y = A >> 1;
    endcase

    Sign_f = Y[1];

    if(Y==2'b00) begin 
        Zero_f = 1;
    end
 
end

endmodule 