class magent extends uvm_agent;
    string name;
    `uvm_component_utils_begin(magent)
    `uvm_field_string(name,UVM_ALL_ON)
    `uvm_component_utils_end
    `NEW_COMP
    function void build();
	    `uvm_info("MAGENT","UVM_NONE",UVM_NONE)
    //    get_config_string("name",name);
	    `uvm_info("count",$sformatf("name=%s",name),UVM_NONE)
    endfunction

endclass
/* // +uvm_set_config_int is set a integer variable for specific hierarchy only others or not get that is in magent 

# UVM_INFO @ 0: reporter [RNTST] Running test start_seq...
# UVM_INFO @ 0: reporter [UVM_CMDLINE_PROC] Applying config setting from the command line: +uvm_set_config_int=uvm_test_top,count,10
# UVM_WARNING c:/uvm-1.2/src/base/uvm_component.svh(3090) @ 0: uvm_test_top [UVM/CFG/GET/DPR] get/set_config_* API has been deprecated. Use uvm_config_db instead.
# UVM_INFO base_test.sv(21) @ 0: uvm_test_top [ID] start_seq
# UVM_INFO base_test.sv(22) @ 0: uvm_test_top [count] count=10
# UVM_INFO magent.sv(8) @ 0: uvm_test_top.e.mg [MAGENT] UVM_NONE
# UVM_INFO magent.sv(10) @ 0: uvm_test_top.e.mg [count] count=0
# UVM_INFO sagent.sv(5) @ 0: uvm_test_top.e.sg [SAGENT] UVM_NONE
# UVM_INFO sagent.sv(6) @ 0: uvm_test_top.e.sg [SAGENT1] UVM_LOW
*/
