class magent extends uvm_agent;
    `uvm_component_utils(magent)
    `NEW_COMP
    function void build();
	    `uvm_info("MAGENT","UVM_NONE",UVM_NONE)
	    `uvm_info("MAGENT1","UVM_LOW",UVM_LOW);
	    `uvm_info("MAGENT2","UVM_MEDIUM",UVM_MEDIUM);
	    `uvm_info("MAGENT3","UVM_HIGH",UVM_HIGH);
	    `uvm_info("MAGENT4","UVM_FULL",UVM_FULL);
	    `uvm_info("MAGENT5","UVM_DEBUG",UVM_DEBUG)
    endfunction
    task run();
        super.run();
	    `uvm_info("RID","UVM_NONE",UVM_NONE)
	    `uvm_info("RID1","UVM_LOW",UVM_LOW);
	    `uvm_info("RID2","UVM_MEDIUM",UVM_MEDIUM);
	    `uvm_info("RID3","UVM_HIGH",UVM_HIGH);
	    `uvm_info("RID4","UVM_FULL",UVM_FULL);
	    `uvm_info("RID5","UVM_DEBUG",UVM_DEBUG)
	endtask

    function void report();
	    `uvm_info("MAREPORT","UVM_NONE",UVM_NONE)
	    `uvm_info("MAREPORT","UVM_LOW",UVM_LOW);
	    `uvm_info("MAREPORT","UVM_MEDIUM",UVM_MEDIUM);
	    `uvm_info("MAREPORT","UVM_HIGH",UVM_HIGH);
	    `uvm_info("MAREPORT","UVM_FULL",UVM_FULL);
	    `uvm_info("MAREPORT","UVM_DEBUG",UVM_DEBUG)
    endfunction
endclass



