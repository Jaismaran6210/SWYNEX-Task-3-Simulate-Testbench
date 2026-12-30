`timescale 1ns/1ps

module digital_controller_tb;
    reg reset, enable, input_a, input_b;
    wire output_y;
    integer pass_count = 0;
    integer fail_count = 0;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    task check_case;
        input [8*24-1:0] test_name;
        input expected;
        begin
            #5;
            if (output_y === expected) begin
                $display("PASS: %0s | expected=%b observed=%b", test_name, expected, output_y);
                pass_count = pass_count + 1;
            end else begin
                $display("FAIL: %0s | expected=%b observed=%b", test_name, expected, output_y);
                fail_count = fail_count + 1;
            end
        end
    endtask

    initial begin
        $display("Task 3 - Digital Controller Testbench");

        // T01: Normal valid binary input; matches supplied practice case T08.
        reset=0; enable=1; input_a=1; input_b=1;
        check_case("T01 normal input", 1'b1);

        // T02: Missing/unknown input is kept as X, not replaced with 0 or 1.
        reset=0; enable=1; input_a=1'bx; input_b=1;
        #5;
        if (output_y === 1'bx) begin
            $display("PASS: T02 missing input | expected=x observed=x");
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL: T02 missing input | expected=x observed=%b", output_y);
            fail_count = fail_count + 1;
        end

        // T03: Constraint violation - Z is not an allowed binary data value.
        // The simulation should propagate an unknown result; input is not coerced.
        reset=0; enable=1; input_a=1'bz; input_b=1;
        #5;
        if (output_y === 1'bx) begin
            $display("PASS: T03 non-binary input (Z) | expected=x observed=x");
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL: T03 non-binary input (Z) | expected=x observed=%b", output_y);
            fail_count = fail_count + 1;
        end

        // Exercise all 16 rows of the supplied truth-table practice data.
        // T01-T16 are enumerated in README and validation_results_reference.csv.
        reset=0; enable=0; input_a=0; input_b=0; check_case("dataset T01", 1'b0);
        reset=0; enable=0; input_a=0; input_b=1; check_case("dataset T02", 1'b0);
        reset=0; enable=0; input_a=1; input_b=0; check_case("dataset T03", 1'b0);
        reset=0; enable=0; input_a=1; input_b=1; check_case("dataset T04", 1'b0);
        reset=0; enable=1; input_a=0; input_b=0; check_case("dataset T05", 1'b0);
        reset=0; enable=1; input_a=0; input_b=1; check_case("dataset T06", 1'b0);
        reset=0; enable=1; input_a=1; input_b=0; check_case("dataset T07", 1'b0);
        reset=0; enable=1; input_a=1; input_b=1; check_case("dataset T08", 1'b1);
        reset=1; enable=0; input_a=0; input_b=0; check_case("dataset T09", 1'b0);
        reset=1; enable=0; input_a=0; input_b=1; check_case("dataset T10", 1'b0);
        reset=1; enable=0; input_a=1; input_b=0; check_case("dataset T11", 1'b0);
        reset=1; enable=0; input_a=1; input_b=1; check_case("dataset T12", 1'b0);
        reset=1; enable=1; input_a=0; input_b=0; check_case("dataset T13", 1'b0);
        reset=1; enable=1; input_a=0; input_b=1; check_case("dataset T14", 1'b0);
        reset=1; enable=1; input_a=1; input_b=0; check_case("dataset T15", 1'b0);
        reset=1; enable=1; input_a=1; input_b=1; check_case("dataset T16", 1'b0);

        $display("SUMMARY: PASS=%0d FAIL=%0d", pass_count, fail_count);
        if (fail_count == 0) $display("OVERALL: PASS");
        else $display("OVERALL: FAIL");
        $finish;
    end
endmodule
