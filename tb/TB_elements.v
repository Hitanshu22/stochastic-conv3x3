`timescale 1ns / 1ps

module TB_elements;

    parameter STREAM_LEN = 256;

    // =========================================================
    // CLOCK / RESET
    // =========================================================
    reg clk;
    reg rst_n;

    // =========================================================
    // CONTROL
    // =========================================================
    reg product_enable;
    reg add_enable;

    // =========================================================
    // INPUTS
    // =========================================================
    reg [23:0] a_row1_in;
    reg [23:0] a_row2_in;
    reg [23:0] a_row3_in;

    reg [23:0] b_row1_in;
    reg [23:0] b_row2_in;
    reg [23:0] b_row3_in;

    // =========================================================
    // OUTPUT
    // =========================================================
    wire signed [15:0] conv_out;

    // =========================================================
    // DUT
    // =========================================================
    matrix_stochastic_top DUT (

        .clk(clk),
        .rst_n(rst_n),

        .product_enable(product_enable),
        .add_enable(add_enable),

        .a_row1_in(a_row1_in),
        .a_row2_in(a_row2_in),
        .a_row3_in(a_row3_in),

        .b_row1_in(b_row1_in),
        .b_row2_in(b_row2_in),
        .b_row3_in(b_row3_in),

        .conv_out(conv_out)

    );

    // =========================================================
    // CLOCK
    // =========================================================
    initial begin

        clk = 1'b0;

        forever #5 clk = ~clk;

    end


    // =========================================================
    // TEST VARIABLES
    // =========================================================

    integer test_number;

    integer expected_result;
    integer expected_sc;

    integer actual_sc;

    integer estimated_result;

    integer error;

    integer pass_count;
    integer fail_count;


    // =========================================================
    // TASK: RUN ONE TEST
    // =========================================================

    task run_test;

        input integer test_id;

        // Image
        input integer a11;
        input integer a12;
        input integer a13;

        input integer a21;
        input integer a22;
        input integer a23;

        input integer a31;
        input integer a32;
        input integer a33;

        // Kernel
        input integer k11;
        input integer k12;
        input integer k13;

        input integer k21;
        input integer k22;
        input integer k23;

        input integer k31;
        input integer k32;
        input integer k33;

        // Expected conventional result
        input integer expected_conv;


        begin

            // ====================================================
            // START TEST
            // ====================================================

            $display("");
            $display("");
            $display("====================================================");
            $display("                 TEST CASE %0d", test_id);
            $display("====================================================");


            // ====================================================
            // RESET
            // ====================================================

            rst_n = 1'b0;

            product_enable = 1'b0;
            add_enable     = 1'b0;

            a_row1_in = 24'h000000;
            a_row2_in = 24'h000000;
            a_row3_in = 24'h000000;

            b_row1_in = 24'h000000;
            b_row2_in = 24'h000000;
            b_row3_in = 24'h000000;

            #20;

            rst_n = 1'b1;

            #20;


            // ====================================================
            // IMAGE
            // ====================================================

            a_row1_in = {
                a11[7:0],
                a12[7:0],
                a13[7:0]
            };

            a_row2_in = {
                a21[7:0],
                a22[7:0],
                a23[7:0]
            };

            a_row3_in = {
                a31[7:0],
                a32[7:0],
                a33[7:0]
            };


            // ====================================================
            // SIGNED KERNEL
            //
            // -2 = FE
            // -1 = FF
            //  0 = 00
            // +1 = 01
            // +2 = 02
            // ====================================================

            b_row1_in = {
                k11[7:0],
                k12[7:0],
                k13[7:0]
            };

            b_row2_in = {
                k21[7:0],
                k22[7:0],
                k23[7:0]
            };

            b_row3_in = {
                k31[7:0],
                k32[7:0],
                k33[7:0]
            };


            // ====================================================
            // DISPLAY INPUT
            // ====================================================

            $display("");
            $display("IMAGE:");
            $display(
                "%5d %5d %5d",
                a11,a12,a13
            );

            $display(
                "%5d %5d %5d",
                a21,a22,a23
            );

            $display(
                "%5d %5d %5d",
                a31,a32,a33
            );


            $display("");
            $display("KERNEL:");

            $display(
                "%5d %5d %5d",
                k11,k12,k13
            );

            $display(
                "%5d %5d %5d",
                k21,k22,k23
            );

            $display(
                "%5d %5d %5d",
                k31,k32,k33
            );


            // ====================================================
            // EXPECTED
            // ====================================================

            expected_result = expected_conv;

            expected_sc =
                (expected_result * STREAM_LEN) / 255;


            $display("");
            $display(
                "Expected conventional result = %0d",
                expected_result
            );

            $display(
                "Expected SC value ~= %0d",
                expected_sc
            );


            // ====================================================
            // PRODUCT GENERATION
            // ====================================================

            #20;

            $display("");
            $display(
                "Starting stochastic multiplication..."
            );

            product_enable = 1'b1;


            repeat(STREAM_LEN)
                @(posedge clk);


            #1;

            product_enable = 1'b0;


            $display(
                "Product generation completed."
            );


            // ====================================================
            // WAIT
            // ====================================================

            #30;


            // ====================================================
            // ACCUMULATION
            // ====================================================

            $display(
                "Starting stochastic accumulation..."
            );

            add_enable = 1'b1;


            repeat(STREAM_LEN)
                @(posedge clk);


            #1;

            add_enable = 1'b0;


            // ====================================================
            // WAIT FOR FINAL RESULT
            // ====================================================

            #30;


            // ====================================================
            // READ RESULT
            // ====================================================

            if (^conv_out === 1'bx) begin

                $display("");
                $display(
                    "ERROR: conv_out = X"
                );

                actual_sc = 0;

            end
            else begin

                actual_sc = $signed(conv_out);

            end


            // ====================================================
            // CONVERT SC RESULT
            //
            // For zero-sum kernels:
            //
            // Real = SC * 255 / 256
            // ====================================================

            estimated_result =
                (actual_sc * 255) / STREAM_LEN;


            // ====================================================
            // ERROR
            // ====================================================

            error =
                estimated_result -
                expected_result;


            if (error < 0)
                error = -error;


            // ====================================================
            // RESULT
            // ====================================================

            $display("");
            $display("--------------------------------------------");

            $display(
                "Expected convolution = %0d",
                expected_result
            );

            $display(
                "Expected SC         ~= %0d",
                expected_sc
            );

            $display(
                "Actual SC           = %0d",
                actual_sc
            );

            $display(
                "Estimated result    = %0d",
                estimated_result
            );

            $display(
                "Absolute error      = %0d",
                error
            );


            // ====================================================
            // PASS / FAIL
            //
            // Stochastic computation naturally has some error.
            // ====================================================

            if (error <= 50) begin

                $display("");
                $display(
                    "******** TEST CASE %0d : PASS ********",
                    test_id
                );

                pass_count = pass_count + 1;

            end
            else begin

                $display("");
                $display(
                    "******** TEST CASE %0d : FAIL ********",
                    test_id
                );

                fail_count = fail_count + 1;

            end


            $display("--------------------------------------------");

        end

    endtask


    // =========================================================
    // MAIN
    // =========================================================

    initial begin

        // ========================================================
        // INITIALIZATION
        // ========================================================

        rst_n = 1'b0;

        product_enable = 1'b0;
        add_enable     = 1'b0;

        a_row1_in = 24'h000000;
        a_row2_in = 24'h000000;
        a_row3_in = 24'h000000;

        b_row1_in = 24'h000000;
        b_row2_in = 24'h000000;
        b_row3_in = 24'h000000;

        pass_count = 0;
        fail_count = 0;


        // ========================================================
        // TEST CASE 1
        //
        // Image:
        //
        // 10 20 30
        // 40 50 60
        // 70 80 90
        //
        // Kernel:
        //
        // -1 -1 -1
        //  0  0  0
        // +1 +1 +1
        //
        // Result:
        //
        // -10-20-30+70+80+90
        // = 180
        // ========================================================

        run_test(

            1,

            10,20,30,
            40,50,60,
            70,80,90,

            -1,-1,-1,
             0, 0, 0,
             1, 1, 1,

            180
        );


        // ========================================================
        // TEST CASE 2
        //
        // SOBEL Gx
        //
        // -1  0 +1
        // -2  0 +2
        // -1  0 +1
        //
        // Expected = 80
        // ========================================================

        run_test(

            2,

            10,20,30,
            40,50,60,
            70,80,90,

            -1, 0, 1,
            -2, 0, 2,
            -1, 0, 1,

            80
        );


        // ========================================================
        // TEST CASE 3
        //
        // SOBEL Gy
        //
        // -1 -2 -1
        //  0  0  0
        // +1 +2 +1
        //
        // Expected = 240
        // ========================================================

        run_test(

            3,

            10,20,30,
            40,50,60,
            70,80,90,

            -1,-2,-1,
             0, 0, 0,
             1, 2, 1,

            240
        );


        // ========================================================
        // TEST CASE 4
        //
        // ZERO KERNEL
        //
        // 0 0 0
        // 0 0 0
        // 0 0 0
        //
        // Expected = 0
        // ========================================================

        run_test(

            4,

            10,20,30,
            40,50,60,
            70,80,90,

             0, 0, 0,
             0, 0, 0,
             0, 0, 0,

            0
        );


        // ========================================================
        // TEST CASE 5
        //
        // DIAGONAL EDGE
        //
        // -1  0 +1
        //  0  0  0
        // +1  0 -1
        //
        // Expected:
        //
        // -10 +30 +70 -90 = 0
        // ========================================================

        run_test(

            5,

            10,20,30,
            40,50,60,
            70,80,90,

            -1, 0, 1,
             0, 0, 0,
             1, 0,-1,

            0
        );


        // ========================================================
        // FINAL SUMMARY
        // ========================================================

        $display("");
        $display("");
        $display("====================================================");
        $display("                  TEST SUMMARY");
        $display("====================================================");

        $display(
            "Total tests = 5"
        );

        $display(
            "Passed      = %0d",
            pass_count
        );

        $display(
            "Failed      = %0d",
            fail_count
        );

        $display("====================================================");


        #50;

        $finish;

    end

endmodule