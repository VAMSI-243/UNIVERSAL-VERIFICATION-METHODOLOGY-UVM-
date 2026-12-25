class sagent extends magent;
    `uvm_component_utils(sagent)
    `NEW_COMP
    function void build();
	    `uvm_info("OVERRIDE","PERFORMING OVERRIDE",UVM_LOW);
    endfunction
endclass

