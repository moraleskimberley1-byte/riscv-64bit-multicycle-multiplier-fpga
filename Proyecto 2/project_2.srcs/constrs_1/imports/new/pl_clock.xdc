# Reloj principal proveniente del PS (pl_clk0) utilizado por el core y la ILA
# Period cambiado de 10.000 ns (100 MHz) a 16.000 ns (62.5 MHz) para cumplir timing
create_clock -name clk_pl_0 -period 16.000 [get_nets {zynq_ultra_ps_e_0_pl_clk0}]
