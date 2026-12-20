class base_test extends uvm_test;
    `uvm_component_utils(base_test)
	`NEW_COMP
	env e;

	function void build();
	    e=env::type_id::create("e",this);
	    `uvm_info("ID","base_test",UVM_MEDIUM)
	endfunction
endclass	

class start_seq extends base_test;
	`uvm_component_utils(start_seq)
	`NEW_COMP

	function void build();
	    super.build();
	   `uvm_info("ID","start_seq",UVM_NONE)
	   uvm_resource_db#(int)::set("GLOBAL","COUNT",10,this);
	endfunction
	
	task run_phase(uvm_phase phase);
		phase.raise_objection(this);
		$display("objection phase 1");
		#200;  
		phase.drop_objection(this);
	endtask

endclass	
