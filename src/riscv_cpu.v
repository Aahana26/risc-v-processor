module riscv_cpu(
    input wire clk,
    input wire reset
);

    //PC
    wire [31:0] pc;
    reg [31:0] next_pc;
    wire [31:0] pc_plus4;

    assign pc_plus4= pc+32'd4;

    //instruction memory
    wire [31:0] instruction;

    instruction_memory imem(
        .address(pc),
        .instruction(instruction)
    );

    //instruction fields
    wire [4:0] rs1;
    wire [4:0] rs2;
    wire [4:0] rd;
    wire [2:0] funct3;

    assign rs1= instruction[19:15];
    assign rs2=instruction[24:20];
    assign rd= instruction[11:7];
    assign funct3=instruction[14:12];

    //control unit 
    wire reg_write;
    wire mem_write;
    wire mem_to_reg;
    wire alu_src;
    wire branch;
    wire branch_ne;
    wire jump;
    wire [2:0] alu_op;

    control_unit cu(
        .instruction(instruction),
        .reg_write(reg_write),
        .mem_write(mem_write),
        .mem_to_reg(mem_to_reg),
        .alu_src(alu_src),
        .branch(branch),
        .branch_ne(branch_ne),
        .jump(jump),
        .alu_op(alu_op)
    );

    //register file
    wire [31:0] read_data1;
    wire [31:0] read_data2;
    wire [31:0] write_back_data;

    register_file rf(
        .clk(clk),
        .reg_write(reg_write),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .write_data(write_back_data),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    //immediate generator
    wire [31:0] immediate;

    immediate_gen ig(
        .instruction(instruction),
        .immediate(immediate)
    );


    // ALU input selection
    wire [31:0] alu_input2;

    assign alu_input2 = alu_src ? immediate : read_data2;

    // ALU
    wire [31:0] alu_result;
    wire zero;

    alu alu_unit (
        .a(read_data1),
        .b(alu_input2),
        .alu_op(alu_op),
        .result(alu_result),
        .zero(zero)
    );

    //data memory
    wire [31:0] memory_read_data;

    data_memory dmem(
        .clk(clk),
        .mem_write(mem_write),
        .address(alu_result),
        .write_data(read_data2),
        .read_data(memory_read_data)
    );

    //write back selection
    assign write_back_data= jump ? pc_plus4 : mem_to_reg ?memory_read_data : alu_result;

    //branch decision
    wire branch_taken;

    assign branch_taken= branch && (branch_ne ? ~zero :zero);

    //next pc selection
    always @(*) begin
        if (jump)
            next_pc= pc+immediate;
        else if (branch_taken)
            next_pc=pc+immediate;
        else
            next_pc=pc_plus4;
    end

    //program counter instance 
    program_counter pc_unit(
        .clk(clk),
        .reset(reset),
        .next_pc(next_pc),
        .pc(pc)
    );

endmodule
