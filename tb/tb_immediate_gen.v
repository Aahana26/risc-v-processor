`timescale 1ns/1ps

module tb_immediate_gen;

    reg [31:0] instruction;
    wire [31:0] immediate;

    immediate_gen uut(
        .instruction(instruction),
        .immediate(immediate)
    );

    initial begin
        $dumpfile("sim/immediate_gen.vcd");
        $dumpvars(0,tb_immediate_gen);

        //test1-I-type: ADDI, immediate=5
        instruction=32'h00500093;
        #10;
        $display("ADDI: immediate=%0d (expected=5)", $signed(immediate));

        //I-type LW, immediate=8
        instruction=32'h00802083;
        #10;
        $display("LW: immediate=%0d (expected 8)", $signed(immediate));

        //SW, immediate=12
        instruction=32'h00302623;
        #10;
        $display("SW:immediate=%0d (expected 12)",$signed(immediate));

        //B-type, BEQ, immediate=8
        instruction=32'h00000463;
        #10;
        $display("BEQ: immediate=%0d (expected 8)",$signed(immediate));

        //J-type:JAL, immediate=16
        instruction=32'h0100006F;
        #10;
        $display("JAL: immediate =%0d (expected 16)", $signed(immediate));

        //negative I-type immediate=-1
        instruction=32'hFFF00093;
        #10;
        $display("Negative ADDI: immediate=%0d (expected -1)",$signed(immediate));

        $finish;
    end
endmodule