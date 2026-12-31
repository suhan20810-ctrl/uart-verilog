
 module test_uart;
    reg clk,reset,load;
    reg [7:0] data;
    wire [7:0] data_rx;
    
    initial 
       begin
      #0  clk=1'b0;
      #10  reset=1'b0;
      #10 reset=1'b1;
      #15 load=1'b1;data=8'hab;
      #100 data=8'hba;
      #1145760 data=8'hab;
      #1145760 data=8'hba;
     
      
       end
    always
      #5 clk=~clk;
      
    top_module DUT(clk,reset,load,data,data_rx);

endmodule
