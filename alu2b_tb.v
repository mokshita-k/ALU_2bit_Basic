module alu2b_tb;
 
reg [1:0] A,B;
reg [2:0] opcode;
wire [1:0] Y;
wire Carry_f,Borrow_f,Zero_f,Sign_f,overflow_f;
// integer i,j,k;

alu2b dut(A,B,opcode,Y,Carry_f,Borrow_f,Zero_f,Sign_f,overflow_f);

initial begin
    {A,B,opcode} = 0;
end

initial begin 
    $dumpfile("alu2b.vcd");
    $dumpvars(0,alu2b_tb);


    A = 11;
    B = 01;
    opcode = 3'b000;
    #10;
    A = 01;
    B = 10;
    opcode = 3'b001;
    #10 opcode = 3'b010;
    #10 opcode = 3'b011;
    #10 opcode = 3'b100;
    #10 opcode = 3'b101;
    #10 opcode = 3'b110;
    #10 opcode = 3'b111;
    #10 A = 10; B =11; opcode = 001;

// for everypossible combination   
//     for(k=0;k<8;k=k+1) begin 
//         opcode = k;
//         for(i=0;i<4;i=i+1) begin 
//         A = i;
//         for(j=0;j<4;j=j+1) begin 
//             B = j;
//             #5;
//         end
//         #5;
//     end
//     #5;
//     end
end

initial begin 
    $monitor("t=%t opcode=%b A=%b B=%b Y=%b Carry_f=%b Borrow_f=%b Zero_f=%b Sign_f=%b overflow_f=%b",$time,opcode,A,B,Y,Carry_f,Borrow_f,Zero_f,Sign_f,overflow_f);
end

endmodule