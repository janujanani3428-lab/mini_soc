module metastability ( 
input clk,         
input async_in,  
output reg sampled //Sampled output (may go metastable) 
); 
// Clock input 
// Asynchronous input signal 
always @(posedge clk) begin 
sampled <= async_in; 
end 
endmodule 
