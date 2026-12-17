# aclk {FREQ_HZ 166666666 CLK_DOMAIN system_sys_clock PHASE 0.0} aclk1 {FREQ_HZ 81247969 CLK_DOMAIN system_mig_7series_0_0_ui_clk PHASE 0}
# Clock Domain: system_sys_clock
create_clock -name aclk -period 6.000 [get_ports aclk]
# Clock Domain: system_mig_7series_0_0_ui_clk
create_clock -name aclk1 -period 12.308 [get_ports aclk1]
# Generated clocks
