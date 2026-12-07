`timescale 1ns/1ps

module tb_logic_demo;
    reg a;
    reg b;
    wire c;

    logic_demo dut(
        .a(a),
        .b(b),
        .c(c)
    );

    initial begin
        $dumpfile("sim/logic_demo.vcd");
        $dumpvars(0, tb_logic_demo);

        a=0;b=0;
        #10;
        $display("a=%b b=%b c=%b",a,b,c);

        a=0;b=1;
        #10;
        $display("a=%b b=%b c=%b",a,b,c);

        a=1;b=0;
        #10;
        $display("a=%b b=%b c=%b",a,b,c);

        a=1;b=1;
        #10;
        $display("a=%b b=%b c=%b",a,b,c);

        $finish;
    end
endmodule

