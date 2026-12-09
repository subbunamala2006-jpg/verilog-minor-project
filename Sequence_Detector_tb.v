`timescale 1ns / 1ps

module Sequence_Detector_tb;

    reg  clock;
    reg  reset;
    reg  data_in;
    wire sequence_detected;

    Sequence_Detector uut (
        .clock(clock),
        .reset(reset),
        .data_in(data_in),
        .sequence_detected(sequence_detected)
    );

    initial begin
        clock = 0;
        forever #5 clock = ~clock;
    end

    reg [9:0] test_stream = 10'b1101011011;
    integer i;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, Sequence_Detector_tb);

        reset   = 1;
        data_in = 0;
        repeat (2) @(negedge clock);
        reset = 0;

        for (i = 9; i >= 0; i = i - 1) begin
            @(negedge clock);
            data_in = test_stream[i];
        end

        repeat (2) @(negedge clock);
        $finish;
    end

endmodule
