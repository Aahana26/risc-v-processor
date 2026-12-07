`timescale 1ns/1ps

module tb_data_memory;

    reg clk;
    reg mem_write;
    reg [31:0] address;
    reg [31:0] write_data;
    wire [31:0] read_data;

    data_memory uut(
        .clk(clk),
        .mem_write(mem_write),
        .address(address),
        .write_data(write_data),
        .read_data(read_data)
    );

    always #5 clk=~clk;

    initial begin
        $dumpfile("sim/data_memory.vcd");
        $dumpvars(0,tb_data_memory);

        clk=0;
        mem_write=0;
        address=32'd0;
        write_data=32'd0;

        @(negedge clk);
        address=32'd0;
        write_data=32'd100;
        mem_write=1;

        @(posedge clk);
        #1;
        mem_write=0;
        $display("address 0: read_data=%0d (expected 100)",read_data);

        @(negedge clk);
        address = 32'd4;
        write_data = 32'd250;
        mem_write = 1;

        @(posedge clk);
        #1;
        mem_write = 0;
        $display("Address 4: read_data=%0d (expected 250)",read_data);

        $finish;
    end
endmodule