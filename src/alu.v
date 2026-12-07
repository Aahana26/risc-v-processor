module alu(
    input wire [31:0] a,
    input wire [31:0] b,
    input wire [2:0] alu_op,
    output reg [31:0] result,
    output wire  zero
);

    localparam alu_add =3'b000;
    localparam alu_sub =3'b001;
    localparam alu_AND =3'b010;
    localparam alu_OR =3'b011;
    localparam alu_SLT =3'b100;

    always@(*) begin
        case(alu_op)
            alu_add: result= a+b;
            alu_sub: result= a-b;
            alu_AND: result= a&b;
            alu_OR: result= a|b;
            alu_SLT: begin
                if($signed(a)<$signed(b))
                    result=32'd1;
                else
                    result=32'd0;
            end

            default: result = 32'd0;

        endcase
    end

    assign zero= (result == 32'd0);

endmodule