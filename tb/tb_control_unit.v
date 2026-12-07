`timescale 1ns/1ps

module tb_control_unit;

    reg [31:0] instruction;

    wire reg_write;
    wire mem_write;
    wire mem_to_reg;
    wire alu_src;
    wire branch;
    wire jump;
    wire branch_ne;
    wire [2:0] alu_op;

    control_unit uut(
        .instruction(instruction),
        .reg_write(reg_write),
        .mem_write(mem_write),
        .mem_to_reg(mem_to_reg),
        .alu_src(alu_src),
        .branch(branch),
        .jump(jump),
        .branch_ne(branch_ne),
        .alu_op(alu_op)
    );

    initial begin
        $dumpfile("sim/control_unit.vcd");
        $dumpvars(0,tb_control_unit);

        //test1-add
        instruction=32'h002081B3;
        #10;
        $display("ADD: reg_write=%0d, alu_op=%b (expected 1, 000)",reg_write,alu_op);

        //test-ADDI
        instruction=32'h00500093;
        #10;
        $display("ADDI: reg_write=%0d, alu_src=%b (expected 1, 1)", reg_write, alu_src);

        //test-LW
        instruction=32'h00802083;
        #10;
        $display("LW: reg_write=%b, mem_to_reg=%b (expected 1,1)", reg_write, mem_to_reg);

        //test 4:SW
        instruction=32'h00302023;
        #10;
        $display("SW: mem_write=%b, alu_src=%b (expected 1, 1)",mem_write, alu_src);


        // Test 5: BEQ
        instruction = 32'h00000463;
        #10;
        $display("BEQ: branch=%b, alu_op=%b (expected 1, 001)",branch, alu_op);

        // Test 6: JAL
        instruction = 32'h0100006F;
        #10;
        $display("JAL: jump=%b, reg_write=%b (expected 1, 1)",jump, reg_write);

        $finish;
    end

endmodule