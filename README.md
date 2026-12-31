#UART in Verilog

UART transmitter and reciever written in Verilog and built with help of Vivado

-Baud Rate:9600
-Clock:50MHz
-Board:DE2 Cyclone EP2C35F672C6

##Files
-src/:design files (transmitter,reciever,top module)

##Simulation

The testbench in tb/uart_tb.v instantiates  a top module from our src codes and then provides us with the output respective to the bits we send with the
help of our test bench and it comes out perfect the output  clear  shows all the datas we have sent.

![UART waveform](docs/waveform.png)


##Steps to Run:
1.Create a new Vivado project and add the files which are in src namely Transitter-x.v(Transmitter),Reciever.v(Reciever) and top-module.v(top_module)
 as different design sources.
2.Add tb as a simulation source and set it as top that is when you put the code top module will be instantiated in it and it will be at the top of heirarchy.
3.Run Behavioural simulation

