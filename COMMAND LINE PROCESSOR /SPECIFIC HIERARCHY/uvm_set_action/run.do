vlib work
vlog tb.sv +incdir+c:/uvm-1.2/src
vsim -novopt -suppress 12110 top -l sim.log \
-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi +UVM_TESTNAME=start_seq     +uvm_set_action=uvm_test_top.e.mg,_ALL_,UVM_INFO,UVM_NO_ACTION
run -all



