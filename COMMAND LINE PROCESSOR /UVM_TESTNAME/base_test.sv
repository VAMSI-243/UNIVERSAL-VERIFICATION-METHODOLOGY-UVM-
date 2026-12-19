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
	    `uvm_info("ID","start_seq",UVM_MEDIUM)
	endfunction
endclass	
