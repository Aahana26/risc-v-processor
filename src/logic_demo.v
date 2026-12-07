module logic_demo(input wire a,input wire b, output wire c);
 assign c=a&b;

endmodule

//$ iverilog -g2012 -o sim/logic_demo.out src/logic_demo.v tb/tb_logic_demo.v
//$ vvp sim/logic_demo.out-gives result
//$ gtkwave sim/logic_demo.vcd-gives waveform