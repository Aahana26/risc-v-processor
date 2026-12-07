`timescale 1ns/1ps

module tb_instruction_memory;

    reg [31:0] address;
    wire [31:0] instruction;

    instruction_memory uut(
        .address(address),
        .instruction(instruction)
    );

    initial begin
        $dumpfile("sim/instruction_memory.vcd");
        $dumpvars(0,tb_instruction_memory);

        address=32'd0;
        #10;
        $display("address= %0d, instruction= %h (expected =500093)", address, instruction);

        address=32'd4;
        #10;
        $display("address= %0d, instruction= %h (expected =A00113)", address, instruction);

        $finish;
    end

endmodule