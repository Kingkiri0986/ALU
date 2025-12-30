`timescale 1ns / 1ps

]odule alu_tb;
    parameter WIDTH = 8;
    parameter CLK_PERIOD = 10;  // 10ns = 100MHz
    
    // Testbench signals
    reg [WIDTH-1:0] a;
    reg [WIDTH-1:0] b;
    reg [3:0] opcode;
    reg clk;
    reg rst_n;
    wire [WIDTH-1:0] result;
    wire zero, carry, overflow;
    
    // Instantiate ALU
    alu #(.WIDTH(WIDTH)) uut (
        .a(a),
        .b(b),
        .opcode(opcode),
        .clk(clk),
        .rst_n(rst_n),
        .result(result),
        .zero(zero),
        .carry(carry),
        .overflow(overflow)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end
    
    // Test procedure
    initial begin
        // Initialize
        a = 0;
        b = 0;
        opcode = 0;
        rst_n = 0;
        
        // Display header
        $display("Time\tOpcode\tA\tB\tResult\tZ\tC\tV");
        $display("------------------------------------------------");
        
        // Reset
        #(CLK_PERIOD*2);
        rst_n = 1;
        #(CLK_PERIOD);
        
        // Test ADD
        a = 8'd15; b = 8'd10; opcode = 4'b0000;
        #(CLK_PERIOD*3);
        $display("%0t\tADD\t%d\t%d\t%d\t%b\t%b\t%b", 
                 $time, a, b, result, zero, carry, overflow);
        
        // Test SUB
        a = 8'd20; b = 8'd5; opcode = 4'b0001;
        #(CLK_PERIOD*3);
        $display("%0t\tSUB\t%d\t%d\t%d\t%b\t%b\t%b", 
                 $time, a, b, result, zero, carry, overflow);
        
        // Test AND
        a = 8'hF0; b = 8'h0F; opcode = 4'b0010;
        #(CLK_PERIOD*3);
        $display("%0t\tAND\t%h\t%h\t%h\t%b\t%b\t%b", 
                 $time, a, b, result, zero, carry, overflow);
        
        // Test OR
        a = 8'hF0; b = 8'h0F; opcode = 4'b0011;
        #(CLK_PERIOD*3);
        $display("%0t\tOR\t%h\t%h\t%h\t%b\t%b\t%b", 
                 $time, a, b, result, zero, carry, overflow);
        
        // Test overflow
        a = 8'd127; b = 8'd1; opcode = 4'b0000;
        #(CLK_PERIOD*3);
        $display("%0t\tADD\t%d\t%d\t%d\t%b\t%b\t%b (Overflow test)", 
                 $time, a, b, result, zero, carry, overflow);
        
        // Test zero flag
        a = 8'd10; b = 8'd10; opcode = 4'b0001;
        #(CLK_PERIOD*3);
        $display("%0t\tSUB\t%d\t%d\t%d\t%b\t%b\t%b (Zero flag test)", 
                 $time, a, b, result, zero, carry, overflow);
        
        #(CLK_PERIOD*5);
        $display("\nSimulation completed successfully!");
        $finish;
    end

endmodule