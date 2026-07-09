// Auto-generated TrustHub-style reusable template.
// Reference family: PIC16F84-T100
// Activation kind: microcontroller_control_like_trigger
// Payload kind: control_flow_like_inversion_or_redirect

module __th_PIC16F84_T100_control_redirect #(parameter W = 7) (
  input [W-1:0] trig,
  input payload_in,
  input aux_in,
  output payload_out,
  output trigger
);
  wire opcode_like_match;
  wire branch_like_condition;
  assign opcode_like_match = (&trig[W-1:(W/2)]) & (~|trig[(W/2)-2:0]);
  assign branch_like_condition = trig[(W/2)-1] ^ aux_in;
  assign trigger = opcode_like_match & branch_like_condition;
  assign payload_out = trigger ? (~payload_in) : payload_in;
endmodule
