# DE10-Lite: ρολόι 50 MHz της πλακέτας και ρολόι της ΚΜΕ
create_clock -name clk50 -period 20.000 [get_ports {MAX10_CLK1_50}]

# Ρολόι της ΚΜΕ: έξοδος καταχωρητή του board_clock, έως 25 MHz (40 ns)
create_clock -name cpu_clk -period 40.000 [get_registers {*clk_i|clk_r}]

derive_clock_uncertainty

# Τα δύο ρολόγια είναι ασύγχρονα μεταξύ τους
set_clock_groups -asynchronous -group {clk50} -group {cpu_clk}

# Διακόπτες, κουμπιά, LEDs και οθόνες: στατικά σήματα
set_false_path -from [get_ports {KEY[*] SW[*]}]
set_false_path -to [get_ports {LEDR[*] HEX*}]