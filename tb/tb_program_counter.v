`timescale 1ns/1ps

module tb_program_counter;

    reg clk;
    reg reset;
    reg [31:0] next_pc;
    wire [31:0] pc;

    program_counter uut(
        .clk(clk),
        .reset(reset),
        .next_pc(next_pc),
        .pc(pc)
    );

    always #5 clk=~clk;
    
    initial begin
        $dumpfile("sim/program_counter.vcd");
        $dumpvars(0,tb_program_counter);

    clk=0;
    reset=1;
    next_pc=32'd0;

    @(posedge clk);
    #1;
    $display("reset: PC=%0d (expected 0)",pc);

    @(negedge clk);
    reset=0;
    next_pc=32'd4;

    @(posedge clk);
    #1;
    $display("first: PC= %0d (expected=4)",pc);

    @(negedge clk);
    next_pc=32'd8;

    @(posedge clk);
    #1;
    $display("second: PC= %0d (expected=8)",pc);

    $finish;
    end
endmodule
