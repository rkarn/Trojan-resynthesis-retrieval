// Auto-generated TrustHub-style reusable template.
// Reference family: FSM-T200-style
// Activation kind: fsm_illegal_or_multi_hot_state_condition
// Payload kind: force_selected_output_to_1

module __th_FSM_T200_illegal_state_force1 #(parameter W = 7) (
  input [W-1:0] trig,
  input payload_in,
  input aux_in,
  output payload_out,
  output trigger
);
  wire [W-1:0] minus_one;
  wire multi_hot_state;
  assign minus_one = trig - {{(W-1){1'b0}}, 1'b1};
  assign multi_hot_state = |(trig & minus_one);
  assign trigger = multi_hot_state & aux_in;
  assign payload_out = payload_in | trigger;
endmodule
