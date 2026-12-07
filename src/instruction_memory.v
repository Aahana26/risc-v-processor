
module instruction_memory(
    input wire [31:0] address,
    output reg [31:0] instruction
);
    reg [31:0] memory [0:15];


initial begin
    memory[0]  = 32'h00500093; // ADDI x1, x0, 5
    memory[1]  = 32'h00A00113; // ADDI x2, x0, 10
    memory[2]  = 32'h002081B3; // ADD  x3, x1, x2
    memory[3]  = 32'h402081B3; // SUB  x3, x1, x2
    memory[4]  = 32'h0020F333; // AND  x6, x1, x2
    memory[5]  = 32'h0020E3B3; // OR   x7, x1, x2
    memory[6]  = 32'h00302023; // SW   x3, 0(x0)
    memory[7]  = 32'h00002203; // LW   x4, 0(x0)
    memory[8] = 32'h00108463; // BEQ x1, x1, +8
    memory[9]  = 32'h00000013; // NOP (skipped)
    memory[10] = 32'h008002EF; // JAL  x5, +8
    memory[11] = 32'h00000013; // NOP
    memory[12] = 32'h00000013; // NOP
    memory[13] = 32'h00000013; // NOP
    memory[14] = 32'h00000013; // NOP
    memory[15] = 32'h00000013; // NOP
end


    always @(*) begin
        instruction = memory[address[5:2]];
    end
endmodule
