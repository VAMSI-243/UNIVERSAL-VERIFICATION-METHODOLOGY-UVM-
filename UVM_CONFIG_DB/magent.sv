class magent extends uvm_agent;
    int count;
    `uvm_component_utils_begin(magent)
    `uvm_field_int(count,UVM_ALL_ON)
    `uvm_component_utils_end
    `NEW_COMP
    function void build();
	    `uvm_info("MAGENT","UVM_NONE",UVM_NONE)
        uvm_config_db#(int)::get(this,"","COUNT",count);
	    `uvm_info("count",$sformatf("count=%0d",count),UVM_NONE)
    endfunction

endclass


