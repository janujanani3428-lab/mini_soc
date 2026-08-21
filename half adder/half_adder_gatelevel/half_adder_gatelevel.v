`timescale 1ns/1ps 
module half_adder_gatelevel( 
input a,        
// First input bit 
input b,        
output sum,     
output carry    
); 
// Sum output 
// Primitive gate instantiation 
xor u1(sum, a, b);     
and u2(carry, a, b);   
endmodule 
