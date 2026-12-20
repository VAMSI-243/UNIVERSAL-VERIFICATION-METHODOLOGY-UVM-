vlib work
vlog tb.sv +incdir+c:/uvm-1.2/src
vsim -novopt -suppress 12110 top -l TIMEOUT.log \
-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi +UVM_TESTNAME=start_seq\
  +UVM_VERBOSITY=UVM_HIGH\
  +UVM_MAX_QUIT_COUNT=3\
  +UVM_TIMEOUT=1000
run -all

