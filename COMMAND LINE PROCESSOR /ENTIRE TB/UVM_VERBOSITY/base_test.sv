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
	    `uvm_info("ID","UVM_NONE",UVM_NONE)
	    `uvm_info("ID1","UVM_LOW",UVM_LOW);
	    `uvm_info("ID2","UVM_MEDIUM",UVM_MEDIUM);
	    `uvm_info("ID3","UVM_HIGH",UVM_HIGH);
	    `uvm_info("ID4","UVM_FULL",UVM_FULL);
		`uvm_info("ID5","UVM_DEBUG",UVM_DEBUG)      //FULL AND DEBUG  NOT PRINTED BECAUSE I GIVEN VERBOSITY IS UVM_HIGH
	endfunction
endclass	
