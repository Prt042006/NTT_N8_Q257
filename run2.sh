#vcs -full64 -sverilog -debug_access+r -kdb AGU_TB.v
#vcs -full64 -sverilog -debug_access+r -kdb NTT_tb.v
#vcs -full64 -sverilog -debug_access+r -kdb mem_tb_new.v
#vcs -full64 -sverilog -debug_access+r -kdb ctrl_unit_tb.v
#vcs -full64 -sverilog -debug_access+r -kdb butterfly_tb.v
vcs -full64 -sverilog -debug_access+r -kdb ntt_top_tb.v

./simv
