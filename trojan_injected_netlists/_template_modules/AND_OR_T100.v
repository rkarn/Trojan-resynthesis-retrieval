// Auto-generated TrustHub-style reusable template.
// Reference family: AND_OR-T100-style
// Activation kind: and_reduction_rare_trigger
// Payload kind: or_payload_force_toward_1

module __th_AND_OR_T100_and_trigger_or_payload #(parameter W = 5) (
  input [W-1:0] trig,
  input payload_in,
  input aux_in,
  output payload_out,
  output trigger
);
  assign trigger = &trig;
  assign payload_out = payload_in | trigger;
endmodule
