// Combinational controller: y is 1 only when reset=0 and enable, input_a, input_b are all 1.
// reset is active-high and has priority. No clock, no stored state.
module controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire y
);
    assign y = ~reset & enable & input_a & input_b;
endmodule
