`timescale 1ns/1ps

module tb_digital_controller;
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;
    wire out;

    // Instantiate the Design Under Test (DUT)
    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .out(out)
    );

    integer i;
    reg [3:0] test_vec;
    reg expected;

    initial begin
        // Create waveform dump file for visual evidence
        $dumpfile("simulation_waveform.vcd");
        $dumpvars(0, tb_digital_controller);

        $display("Case_ID | rst en a b | Expected | Observed | Status");
        $display("--------------------------------------------------");

        // 1. Run all 16 standard cases from practice-data.csv (T01 - T16)
        for (i = 0; i < 16; i = i + 1) begin
            test_vec = i[3:0];
            {reset, enable, input_a, input_b} = test_vec;
            expected = (!reset && enable) ? (input_a & input_b) : 1'b0;
            #10; // Wait 10ns for output to settle
            
            if (out === expected)
                $display("T%02d     |  %b  %b  %b %b |    %b     |    %b     | PASS", 
                         i+1, reset, enable, input_a, input_b, expected, out);
            else
                $display("T%02d     |  %b  %b  %b %b |    %b     |    %b     | FAIL", 
                         i+1, reset, enable, input_a, input_b, expected, out);
        end

        // 2. Validation Case T02: Missing / Uninitialized input (X)
        reset = 0; enable = 1; input_a = 1'bx; input_b = 1;
        #10;
        $display("VAL_T02 |  %b  %b  %b %b |    x     |    %b     | OBSERVED (Missing Input)", 
                 reset, enable, input_a, input_b, out);

        // 3. Validation Case T03: Constraint violation / High-Z floating input (Z)
        reset = 0; enable = 1; input_a = 1'bz; input_b = 1;
        #10;
        $display("VAL_T03 |  %b  %b  %b %b |    x     |    %b     | OBSERVED (Constraint Violation)", 
                 reset, enable, input_a, input_b, out);

        $finish;
    end
endmodule
