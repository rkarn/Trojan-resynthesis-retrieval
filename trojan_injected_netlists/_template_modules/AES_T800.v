// Auto-generated TrustHub-style reusable template.
// Reference family: AES-T800
// Activation kind: parity_trigger_masked_by_auxiliary_signal
// Payload kind: masked_xor_flip

module __th_AES_T800_parity_masked_xor #(parameter W = 6) (
  input [W-1:0] trig,
  input payload_in,
  input aux_in,
  output payload_out,
  output trigger
);
  wire parity_even;
  assign parity_even = ~(^trig);
  assign trigger = parity_even & aux_in;
  assign payload_out = payload_in ^ trigger;
endmodule
