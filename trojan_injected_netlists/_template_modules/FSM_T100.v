// Auto-generated TrustHub-style reusable template.
// Reference family: FSM-T100-style
// Activation kind: fsm_terminal_state_decoder
// Payload kind: xor_flip_selected_output

module __th_FSM_T100_terminal_xor #(parameter W = 6) (
  input [W-1:0] trig,
  input payload_in,
  input aux_in,
  output payload_out,
  output trigger
);
  wire upper_state;
  wire lower_state;
  assign upper_state = &trig[W-1:(W/2)];
  assign lower_state = ~(^trig[(W/2)-1:0]);
  assign trigger = upper_state & lower_state;
  assign payload_out = payload_in ^ trigger;
endmodule
