module async_reset_ff ( 
input clk,        
input rst_n,      
input d,         
output reg q      
); 
// Clock input 
// Active-low asynchronous reset 
// Input data 
// Output 
// Reset has priority and is sampled on negative edge 
always @(posedge clk or negedge rst_n) begin 
if (!rst_n) 
q <= 0;       
else 
q <= d; 
end 
endmodule
