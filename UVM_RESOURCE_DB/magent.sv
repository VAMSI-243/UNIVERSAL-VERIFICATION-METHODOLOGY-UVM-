class magent extends uvm_agent;
    int count;
    `uvm_component_utils_begin(magent)
    `uvm_field_int(count,UVM_ALL_ON)
    `uvm_component_utils_end
    `NEW_COMP
    function void build();
	    `uvm_info("MAGENT","UVM_NONE",UVM_NONE)
        uvm_resource_db#(int)::read_by_type("GLOBAL",count,this);
	    `uvm_info("count",$sformatf("count=%0d",count),UVM_NONE)
    endfunction

endclass

//uvm_resource_db set the variable from the any whre in the tb using scope and key those who have both this that can be used to get the data if we have 1 data of the same data type that time no need key,we can override the data using write_by_name/type   type means no need key remaing all same
        
 //       uvm_resource_db#(int)::write_by_type("GLOBAL",20,this);->to override the data type count to 20
//# UVM_INFO @ 0: reporter [RNTST] Running test start_seq...
//# UVM_WARNING c:/uvm-1.2/src/base/uvm_component.svh(3090) @ 0: uvm_test_top [UVM/CFG/GET/DPR] get/set_config_* API has been deprecated. Use uvm_config_db instead.
//# UVM_INFO base_test.sv(21) @ 0: uvm_test_top [ID] start_seq
//# UVM_INFO base_test.sv(22) @ 0: uvm_test_top [count] count=0
//# UVM_INFO magent.sv(8) @ 0: uvm_test_top.e.mg [MAGENT] UVM_NONE
//# UVM_INFO magent.sv(10) @ 0: uvm_test_top.e.mg [count] count=20
//# UVM_INFO sagent.sv(5) @ 0: uvm_test_top.e.sg [SAGENT] UVM_NONE
//# UVM_INFO sagent.sv(6) @ 0: uvm_test_top.e.sg [SAGENT1] UVM_LOW
