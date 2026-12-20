vlib work
vlog tb.sv +incdir+c:/uvm-1.2/src
vsim -novopt -suppress 12110 top -l phase.log \
-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi +UVM_VERBOSITY=UVM_DEBUG\
	+UVM_PHASE_TRACE 
run -all


