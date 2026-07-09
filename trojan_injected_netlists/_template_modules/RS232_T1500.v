// Auto-generated TrustHub-style reusable template.
// Reference family: RS232-T1500
// Activation kind: counter_like_terminal_condition
// Payload kind: denial_of_service_stuck_at_0

module __th_RS232_T1500_dos_stuck0 #(parameter W = 9) (
  input [W-1:0] trig,
  input payload_in,
  input aux_in,
  output payload_out,
  output trigger
);
  wire counter_like_terminal;
  assign counter_like_terminal = &trig;
  assign trigger = counter_like_terminal;
  assign payload_out = payload_in & (~trigger);
endmodule
