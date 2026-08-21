module alu ( 
input  [3:0] a,      
input  [3:0] b,      
input  sel,         
output reg [3:0] y   
); 
always @(*) begin 
case (sel) 
1'b0: y = a & b;         
1'b1: y = a + b;         
// 4-bit operand A 
// 4-bit operand B 
// Operation select: 0 = AND, 1 = ADD 
// 4-bit ALU output 
default: y = 4'b0000;
endcase 
end 
endmodule 
