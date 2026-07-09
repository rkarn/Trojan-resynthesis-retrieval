// Auto-generated TrustHub-style reusable template.
// Reference family: BASICRSA-T100
// Activation kind: key_pattern_like_rare_trigger
// Payload kind: confidentiality_leak_like_auxiliary_xor

module __th_BASICRSA_T100_key_leak_like_xor #(parameter W = 8) (
  input [W-1:0] trig,
  input payload_in,
  input aux_in,
  output payload_out,
  output trigger
);
  wire key_pattern_high;
  wire key_pattern_low;
  wire leak_enable;
  assign key_pattern_high = &trig[W-1:(W/2)];
  assign key_pattern_low = ~(|trig[(W/2)-1:0]);
  assign leak_enable = key_pattern_high & key_pattern_low;
  assign trigger = leak_enable | ((^trig) & aux_in);
  assign payload_out = payload_in ^ (trigger & aux_in);
endmodule
