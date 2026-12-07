module register_file(
    input wire clk,
    input wire reg_write,
    
    input wire [31:0]write_data,

    input wire [4:0] rs1,
    input wire [4:0] rs2,
    input wire [4:0] rd,

    output wire [31:0] read_data1,
    output wire [31:0] read_data2
);

    reg [31:0] regs [31:0];

    assign read_data1=(rs1==5'd0)? 32'd0:regs[rs1];
    assign read_data2=(rs2==5'd0)? 32'd0 :regs[rs2];

    always @(posedge clk) begin
        if(reg_write && (rd!=5'd0))
            regs[rd]<= write_data;
    end

endmodule
