`timescale 1ns/1ps

module tb_register_file;

    reg clk;
    reg reg_write;
    reg [31:0] write_data;
    reg [4:0] rs1,rs2,rd;

    wire [31:0] read_data1, read_data2;

    register_file dut(
        .clk(clk),
        .reg_write(reg_write),
        .write_data(write_data),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    always #5 clk=~clk;
    
    initial begin
        $dumpfile("sim/register_file.vcd");
        $dumpvars(0,tb_register_file);

        clk=0;
        reg_write=0;
        rs1=0;
        rs2=0;
        write_data=0;

        @(negedge clk);
        rd=1;
        write_data=32'd15; 
        reg_write=1;
        @(posedge clk);
        #1;

        @(negedge clk);
        rd=2;
        write_data=32'd25;
        reg_write=1;
        @(posedge clk);
        #1;

        reg_write=0;
        rs1=1;
        rs2=2;
        #1;
        $display("x1=%0d, x2=%0d", read_data1, read_data2);

        @(negedge clk);
        rd=0;
        write_data=32'd45;
        reg_write=1;
        @(posedge clk);
        #1;

        reg_write=0;
        rs1=0;
        #1;
        $display("x0=%0d",read_data1);

        @(negedge clk);
        reg_write=0;
        rd=1;
        write_data=32'd32;
        @(posedge clk);
        #1;

        rs1=1;
        #1;
        $display("at reg_write=0, ie when the signal for write is 0, shouldnt write anything, the value of x1= %0d, initial value was 15", read_data1);
        
        @(negedge clk);
        reg_write=1;
        rd=1;
        write_data=32'd20;
        @(posedge clk);
        #1;

        reg_write=1;
        rs1=1;
        #1;
        $display("overwriting the value of x1, x1=%0d",read_data1);
        $finish;
    end

endmodule
