module top_module(
    input clk,
    input reset,
    input load,
    input [7:0] data,
    output [7:0] data_rx
    );
    wire tx_rx;
    Transmitter_x dft1 (clk,reset,load,data,tx_rx);
    Reciever dft2 (clk,reset,tx_rx,data_rx);
    
endmodule
