module Transmitter_x(
    input clk,
    input reset,
    input load,
    input [7:0] data,
    output reg tx
    );
    reg [1:0] state;
    parameter IDLE=0,LOAD=1,TRANSMIT=2,STOP=3;
    reg [3:0] bit_count;
    reg [9:0] shift_reg;
    reg [16:0] baud_tik;
    parameter baud_count=100000000/9600;
    
    always @(posedge clk,negedge reset) begin
             if (!reset)
             begin
             bit_count<=0;
             baud_tik<=0;
             shift_reg=0;
             state<=IDLE;
             tx=1;
             end
             else
             begin
             case (state)
             IDLE:begin
             shift_reg<=0;
             baud_tik<=0;
             bit_count<=0;
             tx=1;
             if (load)
             state<=LOAD;
             else 
             state<=IDLE;
             end
             LOAD:
             begin
             shift_reg<={1'b1,data,1'b0};
             state<=TRANSMIT;
             end
             TRANSMIT:
             begin
             if ((baud_tik==baud_count)&&(bit_count<=9))
             begin
             tx<=shift_reg[0];
             shift_reg={0,shift_reg[9:1]};
             bit_count<=bit_count+1;
             baud_tik<=0;
             if (bit_count==9)
             state<=STOP;
             end
             else
             baud_tik<=baud_tik+1'b1;
             end
             STOP:
             begin
             state<=IDLE;
             bit_count<=0;
             baud_tik<=0;
             tx<=1'b1;
             end
             endcase
             end
             end
            
           endmodule
