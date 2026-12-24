module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire out
);
    // Active-high synchronous/combinational reset, active-high enable, 2-input AND
    assign out = (!reset && enable) ? (input_a & input_b) : 1'b0;
endmodule
