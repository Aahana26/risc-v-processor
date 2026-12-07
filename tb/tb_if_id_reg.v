`timescale 1ns/1ps

module tb_if_id_reg;

    reg clk;
    reg reset;
    reg stall;
    reg flush;

    reg [31:0] pc_in;
    reg [31:0] instruction_in;

    wire [31:0] pc_out;
    wire [31:0] instruction_out;

    integer errors;

    if_id_reg uut(
        .clk(clk),
        .reset(reset),
        .stall(stall),
        .flush(flush),
        .pc_in(pc_in),
        .instruction_in(instruction_in),
        .pc_out(pc_out),
        .instruction_out(instruction_out)
    );

    always #5 clk=~clk;

    initial begin
        clk=0;
        reset=1;
        stall=0;
        flush=0;
        pc_in=0;
        instruction_in=0;
        errors=0;

        $dumpfile("sim/if_id_reg.vcd");
        $dumpvars(0,tb_if_id_reg);

        //test-reset
        #12;
        if(pc_out ==0 && instruction_out==0)
            $display("Pass: reset verified");
        else begin
            $display("Fail: reset");
            errors=errors+1;
        end

        //test-normal capture
        @(negedge clk);
        reset=0;
        pc_in=32'h00000004;
        instruction_in=32'h00500093;

        @(posedge clk);
        #1;
        if(pc_out==32'h00000004 && instruction_out==32'h00500093)
            $display("Pass:normal capture verified");
        else begin
            $display("Fail-normal capture");
            errors=errors+1;
        end

        //test-stall
        @(negedge clk);
        stall=1;
        pc_in=32'h00000008;
        instruction_in=32'h00A00113;

        @(posedge clk);
        #1;

        if(pc_out==32'h00000004 && instruction_out==32'h00500093)
            $display("pass: stall verified");
        else begin
            $display("fail: stall");
            errors=errors+1;
        end
         //test- flush
        @(negedge clk)
        stall=0;
        flush=1;

        @(posedge clk);
        #1;

        if(pc_out==0 && instruction_out==0)
            $display("pass-flush verified");
        else begin
            $display("fail-flush");
            errors=errors+1;
        end

        @(negedge clk);
        flush=0;
        pc_in=32'h0000000C;
        instruction_in=32'h002081B3;

        @(posedge clk);
        #1;

        if(pc_out==32'h0000000C && instruction_out==32'h002081B3)
            $display("pass:capture after flush verified");
        else begin
            $display("fail-capture after flush");
            errors=errors+1;
        end

        if (errors == 0)
            $display("\nALL IF/ID TESTS PASSED");
        else
            $display("\nTESTS FAILED: %0d errors", errors);

        $finish;

    end

endmodule        

