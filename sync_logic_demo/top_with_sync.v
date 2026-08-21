module top_with_sync ( 
input clk,              
// Second flop settles metastability 
// Top module that integrates reset and CDC synchronizers 
// Main clock input
input async_reset,      
input async_signal,     
output synced_reset,    
output synced_signal    
); 
// Global asynchronous reset 
// CDC input from another domain 
// Cleaned reset 
// Cleaned signal 
// Instantiate the reset synchronizer 
reset_sync u_reset_sync ( 
.clk(clk),
.async_reset(async_reset), 
.sync_reset(synced_reset) 
); 
// Instantiate the 2-stage CDC synchronizer 
cdc_sync u_cdc_sync ( 
.clk(clk), 
.async_in(async_signal), 
.sync_out(synced_signal) 
); 
endmodule
