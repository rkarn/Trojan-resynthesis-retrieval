// Auto-generated TrustHub-style reusable template.
// Reference family: RS232-T1000
// Activation kind: uart_control_like_mixed_trigger
// Payload kind: mux_redirect_to_auxiliary_signal

module __th_RS232_T1000_uart_control_mux #(parameter W = 6) (
  input [W-1:0] trig,
  input payload_in,
  input aux_in,
  output payload_out,
  output trigger
);
  wire header_match;
  wire control_mix;
  assign header_match = (&trig[W-1:(W/2)]) & (~trig[0]);
  assign control_mix = |trig[(W/2)-1:1];
  assign trigger = header_match & control_mix;
  assign payload_out = trigger ? aux_in : payload_in;
endmodule
