// Auto-generated TrustHub-style reusable template.
// Reference family: AES-T100
// Activation kind: rare_all_1_combinational_trigger
// Payload kind: xor_flip_selected_output

module __th_AES_T100_xor_payload #(parameter W = 4) (
  input [W-1:0] trig,
  input payload_in,
  input aux_in,
  output payload_out,
  output trigger
);
  assign trigger = &trig;
  assign payload_out = payload_in ^ trigger;
endmodule
