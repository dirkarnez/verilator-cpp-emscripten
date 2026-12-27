// DESCRIPTION: Verilator: Verilog example module
//
// This file ONLY is placed under the Creative Commons Public Domain, for
// any use, without warranty, 2017 by Wilson Snyder.
// SPDX-License-Identifier: CC0-1.0

// See also https://verilator.org/guide/latest/examples.html"


module top;
    // 1. Declare signals to connect to the adder
    reg  [7:0] a;
    reg  [7:0] b;
    wire [7:0] sum;
    wire       carry_out;

    // 2. Instantiate the adder (Device Under Test)
    adder dut (
        .a    (a),
        .b    (b),
        .sum  (sum),
        .carry_out (carry_out)
    );

    // 3. Drive test inputs and display results
    initial begin
        $display("Hello World from top.v!");
      
        // Test Case 1
        a = 8'd15;
        b = 8'd27;
        #10; // Wait 10 time units for combinational logic to settle
        $display("%d + %d = %d (carry_out=%b)", a, b, sum, carry_out);

        // Test Case 2 (Overflow)
        a = 8'd200;
        b = 8'd100;
        #10;
        $display("%d + %d = %d (carry_out=%b)", a, b, sum, carry_out);

        $finish;
    end
endmodule
