module alu #(
    parameter WIDTH = 16
)(
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    input  wire [3:0]       opcode,
    input  wire             clk,
    input  wire             rst_n,
    output reg  [WIDTH-1:0] result,
    output reg              zero,
    output reg              overflow
);

    // Opcode definitions
    localparam ADD  = 4'b0000;
    localparam SUB  = 4'b0001;
    localparam AND  = 4'b0010;
    localparam OR   = 4'b0011;
    localparam XOR  = 4'b0100;
    localparam SLL  = 4'b0101; // Shift left logical
    localparam SRL  = 4'b0110; // Shift right logical
    localparam SLT  = 4'b0111; // Set less than
    localparam MUL  = 4'b1000; // Multiply
    localparam NOT  = 4'b1001;
    
    reg [WIDTH-1:0] temp_result;
    reg temp_overflow;
    
    always @(*) begin
        temp_overflow = 1'b0;
        
        case(opcode)
            ADD: begin
                {temp_overflow, temp_result} = a + b;
            end
            
            SUB: begin
                {temp_overflow, temp_result} = a - b;
            end
            
            AND: begin
                temp_result = a & b;
            end
            
            OR: begin
                temp_result = a | b;
            end
            
            XOR: begin
                temp_result = a ^ b;
            end
            
            SLL: begin
                temp_result = a << b[3:0];
            end
            
            SRL: begin
                temp_result = a >> b[3:0];
            end
            
            SLT: begin
                temp_result = ($signed(a) < $signed(b)) ? 16'd1 : 16'd0;
            end
            
            MUL: begin
                temp_result = a * b[7:0]; // Simplified multiplication
            end
            
            NOT: begin
                temp_result = ~a;
            end
            
            default: begin
                temp_result = {WIDTH{1'b0}};
            end
        endcase
    end
    
    // Registered outputs
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            result   <= {WIDTH{1'b0}};
            zero     <= 1'b0;
            overflow <= 1'b0;
        end else begin
            result   <= temp_result;
            zero     <= (temp_result == {WIDTH{1'b0}});
            overflow <= temp_overflow;
        end
    end

endmodule