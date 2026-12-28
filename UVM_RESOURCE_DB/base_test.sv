class base_test extends uvm_test;
    int count;
    `uvm_component_utils_begin(base_test)
    `uvm_field_int(count,UVM_ALL_ON)
    `uvm_component_utils_end
	`NEW_COMP
    env e;
	function void build();
	    `uvm_info("ID","base_test",UVM_MEDIUM)
        e=env::type_id::create("e",this);
	endfunction
endclass	

class start_seq extends base_test;
	`uvm_component_utils(start_seq)
	`NEW_COMP

	function void build();
        super.build();
        get_config_int("count",count);
	    `uvm_info("ID","start_seq",UVM_NONE)
	    `uvm_info("count",$sformatf("count=%0d",count),UVM_NONE)
        uvm_resource_db#(int)::set("GLOBAL","COUNT",10,this);
	endfunction
endclass	


