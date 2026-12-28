class sagent extends uvm_agent;
    `uvm_component_utils(sagent)
    `NEW_COMP
    function void build();
	    `uvm_info("SAGENT","UVM_NONE",UVM_NONE)
	    `uvm_info("SAGENT1","UVM_LOW",UVM_LOW);
	    `uvm_info("SAGENT2","UVM_MEDIUM",UVM_MEDIUM);
	    `uvm_info("SAGENT3","UVM_HIGH",UVM_HIGH);
	    `uvm_info("SAGENT4","UVM_FULL",UVM_FULL);
	    `uvm_info("SAGENT5","UVM_DEBUG",UVM_DEBUG)
    endfunction
endclass

