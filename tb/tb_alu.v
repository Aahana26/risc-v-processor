`timescale 1ns/1ps

module tb_alu;

    reg [31:0] a;
    reg [31:0] b;
    reg [2:0] alu_op;
    wire [31:0] result;
    wire zero;

    alu dut(
        .a(a),
        .b(b),
        .alu_op(alu_op),
        .result(result),
        .zero(zero)
    );

    initial begin
        $dumpfile("sim/alu.vcd");
        $dumpvars(0,tb_alu);

        a=32'd5; b=32'd3; alu_op=3'b000;
        #10;
        $display("add: result = %0d, zero=%b", result, zero);

        a=32'd8; b=32'd5; alu_op= 3'b001;
        #10;
        $display("subtract: result= %0d, zero= %b", result, zero);

        a=32'd5; b=32'd3; alu_op= 3'b010;
        #10;
        $display("and: result= %0d, zero= %b", result, zero);

        a=32'd5; b=32'd3; alu_op=3'b011;
        #10;
        $display("or: result= %0d, zero= %b", result, zero);

        a=32'd3; b=32'd5; alu_op=3'b100;
        #10;
        $display("set less than: result=%0d, zero= %b", result, zero);

        //test zero flag: 5-5=0
        a=32'd5; b=32'd5; alu_op=3'b001;
        #10;
        $display("sub zero test: result= %0d, zero=%b", result, zero);

        $finish;
    end

endmodule
        
    