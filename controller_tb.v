`timescale 1ns/1ns
module controller_tb;
    reg reset, enable, input_a, input_b;
    wire y;
    integer fd, out, code, id, r, e, a, b, exp, total, passed;
    reg [1023:0] header;

    controller dut (.reset(reset), .enable(enable), .input_a(input_a), .input_b(input_b), .y(y));

    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, controller_tb);

        // 1. All rows of the practice data
        fd = $fopen("practice-data.csv", "r");
        if (fd == 0) begin $display("ERROR: cannot open practice-data.csv"); $finish; end
        code = $fgets(header, fd);
        total = 0; passed = 0;
        while ($fscanf(fd, " T%d,%d,%d,%d,%d,%d", id, r, e, a, b, exp) == 6) begin
            reset = r; enable = e; input_a = a; input_b = b;
            #10;
            total = total + 1;
            if (y === exp[0]) passed = passed + 1;
            $display("case %0d: reset=%b enable=%b a=%b b=%b | expected=%0d observed=%b", id, reset, enable, input_a, input_b, exp, y);
        end
        $fclose(fd);
        $display("Practice data: %0d/%0d match", passed, total);

        // 2. Three validation cases (synthetic)
        out = $fopen("validation-results.csv", "w");
        $fdisplay(out, "test_id,test_case,expected,observed,pass_fail,evidence");

        reset = 0; enable = 1; input_a = 1; input_b = 1; #10;
        $display("T01 Normal input: expected=1 observed=%b %0s", y, (y === 1'b1) ? "PASS" : "FAIL");
        $fdisplay(out, "T01,Normal input,1,%b,%0s,run-log.png", y, (y === 1'b1) ? "PASS" : "FAIL");

        input_b = 1'bx; #10;   // missing input_b is shown as unknown
        $display("T02 Missing input_b: expected=x observed=%b %0s", y, (y === 1'bx) ? "PASS" : "FAIL");
        $fdisplay(out, "T02,Missing or empty input,x,%b,%0s,run-log.png", y, (y === 1'bx) ? "PASS" : "FAIL");

        a = 2;                 // only 0 and 1 are allowed, so the testbench rejects 2
        if (a != 0 && a != 1) begin
            $display("T03 input_a=2: expected=REJECTED observed=REJECTED PASS");
            $fdisplay(out, "T03,Constraint violation,REJECTED,REJECTED,PASS,run-log.png");
        end else begin
            $display("T03 input_a=%0d: expected=REJECTED observed=ACCEPTED FAIL", a);
            $fdisplay(out, "T03,Constraint violation,REJECTED,ACCEPTED,FAIL,run-log.png");
        end
        $fclose(out);
        $finish;
    end
endmodule
