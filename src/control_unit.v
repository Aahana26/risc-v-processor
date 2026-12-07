
module control_unit(
    input wire [31:0] instruction,
    output reg reg_write,
    output reg mem_write,
    output reg mem_to_reg,
    output reg alu_src,
    output reg branch,
    output reg branch_ne,
    output reg jump,
    output reg [2:0] alu_op
);
    wire [6:0] opcode = instruction[6:0];
    wire [2:0] funct3 = instruction[14:12];
    wire funct7_bit30 = instruction[30];

    always @(*) begin
        reg_write = 0;
        mem_write = 0;
        mem_to_reg = 0;
        alu_src = 0;
        branch = 0;
        branch_ne = 0;
        jump = 0;
        alu_op = 3'b000;

        case (opcode)
            // R-type: ADD, SUB, AND, OR
            7'b0110011: begin
                reg_write = 1;
                case (funct3)
                    3'b000: begin
                        if (funct7_bit30)
                            alu_op = 3'b001; // SUB
                        else
                            alu_op = 3'b000; // ADD
                    end
                    3'b111: alu_op = 3'b010; // AND
                    3'b110: alu_op = 3'b011; // OR
                    default: begin
                        reg_write = 0;
                        alu_op = 3'b000;
                    end
                endcase
            end

            // I-type: ADDI
            7'b0010011: begin
                if (funct3 == 3'b000) begin
                    reg_write = 1;
                    alu_src = 1;
                    alu_op = 3'b000;
                end
            end

            // Load word: LW
            7'b0000011: begin
                if (funct3 == 3'b010) begin
                    reg_write = 1;
                    mem_to_reg = 1;
                    alu_src = 1;
                    alu_op = 3'b000;
                end
            end

            // Store word: SW
            7'b0100011: begin
                if (funct3 == 3'b010) begin
                    mem_write = 1;
                    alu_src = 1;
                    alu_op = 3'b000;
                end
            end

            // Conditional branches: BEQ and BNE
            7'b1100011: begin
                if (funct3 == 3'b000 || funct3 == 3'b001) begin
                    branch = 1;
                    alu_op = 3'b001;
                    if (funct3 == 3'b001)
                        branch_ne = 1;
                end
            end

            // JAL
            7'b1101111: begin
                reg_write = 1;
                jump = 1;
            end

            default: begin
            end
        endcase
    end
endmodule
