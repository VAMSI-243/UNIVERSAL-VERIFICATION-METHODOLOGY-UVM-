class base_test extends uvm_test;
    `uvm_component_utils(base_test)
	`NEW_COMP

	function void build();
	    `uvm_info("ID","base_test",UVM_MEDIUM)
	endfunction
endclass	

class start_seq extends uvm_test;
	`uvm_component_utils(start_seq)
	`NEW_COMP

	function void build();
	   `uvm_info("ID","start_seq",UVM_NONE)
	endfunction
	
	task run_phase(uvm_phase phase);
		phase.raise_objection(this);
		#2000;                       //HERE I MENTION DELAY AT 2000NS BUT ENDS SIMULATION AT 1000NS ONLY BECAUSE I USE COMMAND UVM_TIMEOUT  ,IT WILL TERMINATE THE SIMULATION WHEHEVER IT HITS
		phase.drop_objection(this);
	endtask

endclass	
