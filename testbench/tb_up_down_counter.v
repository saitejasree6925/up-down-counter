`timescale 1ns/1ps

module tb_up_down_counter;

    reg clk;
    reg reset;
    reg up_down;
    wire [3:0] count;

    // Instantiate DUT
    up_down_counter DUT (
        .clk(clk),
        .reset(reset),
        .up_down(up_down),
        .count(count)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        // Initialize signals
        clk = 0;
        reset = 1;
        up_down = 1;

        // Reset counter
        #10;
        reset = 0;

        // Up counting
        #80;

        // Down counting
        up_down = 0;
        #80;

        // Reset again
        reset = 1;
        #10;
        reset = 0;

        #30;

        $finish;
    end

    // Monitor values
    initial begin
        $monitor("Time=%0t | Reset=%b | Up_Down=%b | Count=%d",
                 $time, reset, up_down, count);
    end

    // Generate waveform
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_up_down_counter);
    end

endmodule