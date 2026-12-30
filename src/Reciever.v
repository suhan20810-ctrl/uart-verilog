module Reciever(
    input clk,
    input reset,
    input rx,
    output reg [7:0] data_rx
    );
    reg [1:0] state;
    parameter IDLE=0,RECIEVE=1,STOP=2;
    reg [3:0] bit_count;
    parameter baud_count=100000000/9600;
    reg [15:0] baud_tik;
    reg [9:0] shift_reg;
    reg sampling_bit;
    always@(posedge clk,negedge reset)
          begin
             if (!reset)
             begin
                state<=IDLE;
                baud_tik<=0;
                bit_count<=0;
                data_rx<=0;
                shift_reg<=0;
                end
             else 
                case (state)
                   IDLE:
                   begin
                     baud_tik<=0;
                     bit_count<=0;
                     if (!rx)
                       state<=RECIEVE;
                     else
                       state<=IDLE;
                   end
                   RECIEVE:
                   begin
                      if (baud_tik==(baud_count/2))
                          begin
                          sampling_bit<=rx;
                          baud_tik<=baud_tik+1;
                          end
                      else if (baud_tik==baud_count && bit_count<=9)
                          begin
                          bit_count<=bit_count+1;
                          shift_reg<={sampling_bit,shift_reg[9:1]};
                          baud_tik<=0;
                          if (bit_count==9)
                             state<=STOP;
                          end
                
                      else
                          begin
                          baud_tik<=baud_tik+1;
                          end
                   end
                   STOP:
                   begin
                      state<=IDLE;
                      bit_count<=0;
                      data_rx<=shift_reg[8:1];
                   end
                   endcase
                   end
                   
                   
                     
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
endmodule
