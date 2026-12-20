vlib work
vlog tb.sv +incdir+c:/uvm-1.2/src
vsim -novopt -suppress 12110 top -l sim1.log \
-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi +UVM_TESTNAME=start_seq\
  +UVM_RESOURCE_DB_TRACE \
  +UVM_TIMEOUT=1000
run -all

