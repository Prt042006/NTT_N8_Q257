#vcs -full64 -sverilog -debug_access+r -kdb AGU_TB.v
#vcs -full64 -sverilog -debug_access+r -kdb NTT_tb.v
#vcs -full64 -sverilog -debug_access+r -kdb mem_tb_new.v
#vcs -full64 -sverilog -debug_access+r -kdb ctrl_unit_tb.v
#vcs -full64 -sverilog -debug_access+r -kdb butterfly_tb.v
#vcs -full64 -sverilog -debug_access+r -kdb ntt_top_tb.v
#./simv


##############################################################
vcs -full64 -sverilog -kdb -debug_access+all \
    -cm line+cond+fsm+tgl+branch+assert \
    -cm_dir ./cov_db.vdb \
    ntt_top_tb.v -o simv

./simv -cm line+cond+fsm+tgl+branch+assert \
       -cm_dir ./cov_db.vdb \
       -cm_name test_run_1


# verdi -cov -covdir ./cov_db.vdb &

