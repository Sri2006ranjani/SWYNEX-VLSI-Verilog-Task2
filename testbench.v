module testbench;

reg reset;
reg enable;
reg input_a;
reg input_b;

wire output_signal;

integer i;
integer passed;
integer failed;
reg expected_output;

digital_controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_signal(output_signal)
);

initial begin
    passed = 0;
    failed = 0;

    $display("Digital Controller Validation Started");

    // Test all 16 supplied input combinations
    for (i = 0; i < 16; i = i + 1) begin
        {reset, enable, input_a, input_b} = i;
        #10;

        expected_output = (i == 7) ? 1'b1 : 1'b0;

        if (output_signal === expected_output) begin
            passed = passed + 1;
            $display("Test %0d: PASS | Output = %b",
                     i + 1, output_signal);
        end
        else begin
            failed = failed + 1;
            $display("Test %0d: FAIL | Expected = %b, Actual = %b",
                     i + 1, expected_output, output_signal);
        end
    end

    $display("------------------------------");
    $display("Total Passed: %0d", passed);
    $display("Total Failed: %0d", failed);

    // Missing input validation
    $display("Missing input test:");
    reset = 0;
    enable = 1;
    input_a = 1'bx;
    input_b = 1;
    #10;
    $display("Expected = X, Observed = %b", output_signal);

    // Constraint violation validation
    $display("Constraint violation test:");
    reset = 0;
    enable = 1;
    input_a = 1'bz;
    input_b = 1;
    #10;
    $display("Expected = X, Observed = %b", output_signal);

    $finish;
end

endmodule