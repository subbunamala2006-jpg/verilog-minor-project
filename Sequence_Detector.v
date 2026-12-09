module Sequence_Detector (
    input  wire clock,
    input  wire reset,
    input  wire data_in,
    output reg  sequence_detected
);

    parameter S0 = 3'b000, // Initial
              S1 = 3'b001, // Saw '1'
              S2 = 3'b010, // Saw '10'
              S3 = 3'b011, // Saw '101'
              S4 = 3'b100; // Saw '1011'

    reg [2:0] current_state, next_state;

    always @(posedge clock) begin
        if (reset)
            current_state <= S0;
        else
            current_state <= next_state;
    end

    always @(*) begin
        next_state        = S0;
        sequence_detected = 1'b0;

        case (current_state)
            S0: next_state = data_in ? S1 : S0;
            S1: next_state = data_in ? S1 : S2;
            S2: next_state = data_in ? S3 : S0;
            S3: next_state = data_in ? S4 : S2;
            S4: begin
                sequence_detected = 1'b1;
                next_state        = data_in ? S1 : S2;
            end
            default: begin
                next_state        = S0;
                sequence_detected = 1'b0;
            end
        endcase
    end

endmodule
