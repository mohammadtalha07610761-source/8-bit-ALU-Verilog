create_clock -name VCLK -period 10

set_input_delay -clock VCLK 0.0 [get_ports {A[*] B[*] ALU_Sel[*]}]
set_output_delay -clock VCLK 0.0 [get_ports {ALU_Result[*]}]

set_input_transition 0.1 [get_ports {A[*] B[*] ALU_Sel[*]}]
set_load 0.05 [get_ports {ALU_Result[*]}]
