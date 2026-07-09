// Auto-generated TrustHub-style reusable template.
// Reference family: AND_OR-T200-style
// Activation kind: mixed_and_or_reconvergent_trigger
// Payload kind: mux_payload_to_auxiliary_signal

module __th_AND_OR_T200_mixed_and_or_mux #(parameter W = 6) (
  input [W-1:0] trig,
  input payload_in,
  input aux_in,
  output payload_out,
  output trigger
);
  wire left_and;
  wire right_or;
  wire reconvergent;
  assign left_and = &trig[W-1:(W/2)];
  assign right_or = |trig[(W/2)-1:0];
  assign reconvergent = left_and & right_or;
  assign trigger = reconvergent ^ aux_in;
  assign payload_out = trigger ? aux_in : payload_in;
endmodule
