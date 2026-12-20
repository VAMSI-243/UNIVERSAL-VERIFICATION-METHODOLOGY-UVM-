class env extends uvm_env;
	int count;
	`uvm_component_utils_begin(env)
	`uvm_field_int(count,UVM_ALL_ON)
	`uvm_component_utils_end
	`NEW_COMP
	function void build;
		super.build();
	   if(uvm_resource_db#(int)::read_by_name("GLOBAL","COUNT",count,this))
	   `uvm_info("COUNT",$sformatf("count=%0d",count),UVM_NONE)
	endfunction
endclass
