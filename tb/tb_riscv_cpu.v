
`timescale 1ns/1ps

module tb_riscv_cpu;

    reg clk;
    reg reset;
    integer errors;

    reg branch_not_taken_pass;
    reg branch_taken_pass;

    riscv_cpu uut (
        .clk(clk),
        .reset(reset)
    );

    // 10 ns clock period
    always #5 clk = ~clk;

    // Verify BEQ taken or BNE not taken at PC = 0x20.
    always @(negedge clk) begin
        if (!reset &&
            uut.pc === 32'h00000020) begin

            // BEQ x1, x1, +8
            if (uut.instruction === 32'h00108463) begin
                if (uut.branch &&
                    !uut.branch_ne &&
                    uut.zero &&
                    uut.next_pc === 32'h00000028) begin

                    if (!branch_taken_pass)
                        $display("PASS: BEQ taken behavior verified");

                    branch_taken_pass = 1;
                end
            end

            // BNE x1, x1, +8
            if (uut.instruction === 32'h00109463) begin
                if (uut.branch &&
                    uut.branch_ne &&
                    uut.zero &&
                    uut.next_pc === 32'h00000024) begin

                    if (!branch_not_taken_pass)
                        $display("PASS: BNE not taken when registers are equal");

                    branch_not_taken_pass = 1;
                end
            end
        end
    end

    initial begin
        $dumpfile("sim/riscv_cpu.vcd");
        $dumpvars(0, tb_riscv_cpu);

        clk = 0;
        reset = 1;
        errors = 0;
        branch_not_taken_pass = 0;
        branch_taken_pass = 0;

        #10;
        reset = 0;

        // Allow the program to execute
        #110;

        $display("\n===== RISC-V CPU TEST RESULTS =====");

        if (uut.rf.regs[1] === 32'd5)
            $display("PASS: ADDI x1 = 5");
        else begin
            $display("FAIL: x1 = %h", uut.rf.regs[1]);
            errors = errors + 1;
        end

        if (uut.rf.regs[2] === 32'd10)
            $display("PASS: ADDI x2 = 10");
        else begin
            $display("FAIL: x2 = %h", uut.rf.regs[2]);
            errors = errors + 1;
        end

        if (uut.rf.regs[3] === 32'hFFFFFFFB)
            $display("PASS: SUB x3 = -5");
        else begin
            $display("FAIL: x3 = %h", uut.rf.regs[3]);
            errors = errors + 1;
        end

        if (uut.rf.regs[6] === 32'd0)
            $display("PASS: AND x6 = 0");
        else begin
            $display("FAIL: AND x6 = %h", uut.rf.regs[6]);
            errors = errors + 1;
        end

        if (uut.rf.regs[7] === 32'd15)
            $display("PASS: OR x7 = 15");
        else begin
            $display("FAIL: OR x7 = %h", uut.rf.regs[7]);
            errors = errors + 1;
        end

        if (uut.dmem.memory[0] === 32'hFFFFFFFB)
            $display("PASS: SW stored -5 in memory");
        else begin
            $display("FAIL: memory[0] = %h", uut.dmem.memory[0]);
            errors = errors + 1;
        end

        if (uut.rf.regs[4] === 32'hFFFFFFFB)
            $display("PASS: LW loaded -5 into x4");
        else begin
            $display("FAIL: x4 = %h", uut.rf.regs[4]);
            errors = errors + 1;
        end

        if (branch_taken_pass)
            $display("PASS: BEQ taken behavior verified");
        else if (branch_not_taken_pass)
            $display("PASS: BNE not-taken behavior verified");
        else begin
            $display("FAIL: No branch behavior verified");
            errors = errors + 1;
        end

        if (uut.rf.regs[5] === 32'h0000002C)
            $display("PASS: JAL saved return address in x5");
        else begin
            $display("FAIL: JAL x5 expected 44, got %0d",
                     uut.rf.regs[5]);
            errors = errors + 1;
        end

        if (errors == 0)
            $display("\nALL CHECKS PASSED");
        else
            $display("\nTESTS FAILED: %0d error(s)", errors);

        $finish;
    end

endmodule
