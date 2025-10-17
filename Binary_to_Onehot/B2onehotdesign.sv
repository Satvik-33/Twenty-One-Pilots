
module Binary_to_Onehot #(
  parameter BIN_W     = 4,                     
  parameter ONE_HOT_W = (1 << BIN_W)          
)(
  input  wire [BIN_W-1:0]     bin_i,           
  output wire [ONE_HOT_W-1:0] one_hot_o        

  
  assign one_hot_o = (1 << bin_i);

endmodule
