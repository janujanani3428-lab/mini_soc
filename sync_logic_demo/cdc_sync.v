module cdc_sync ( 
input clk,             
input async_in,        
output reg sync_out    
); 
reg stage1;            
// 2-stage flip-flop synchronizer 
// Destination clock 
// Asynchronous input signal 
// Synchronized output 
// Intermediate register 
always @(posedge clk) begin 
stage1   <= async_in;     
sync_out <= stage1;       
end 
endmodule

