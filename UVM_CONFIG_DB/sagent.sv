class sagent extends uvm_agent;
    `uvm_component_utils(sagent)
    `NEW_COMP
    int count;
    function void build();
	    `uvm_info("SAGENT","UVM_DEBUG",UVM_DEBUG)
        uvm_config_db#(int)::get(this,"","COUNT",count);
	    `uvm_info("count",$sformatf("count=%0d",count),UVM_NONE)
    endfunction
endclass

