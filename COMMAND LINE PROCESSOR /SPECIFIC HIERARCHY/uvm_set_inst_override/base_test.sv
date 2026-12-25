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
	endfunction
endclass	
// here we are performing override the magent with sagent ,this can be happened when both are having parent and child inheritance
/*
 UVM_INFO @ 0: reporter [RNTST] Running test start_seq...
# UVM_INFO @ 0: reporter [INSTOVR] Applying instance override from the command line: +uvm_set_inst_override=magent,sagent,*
# UVM_WARNING c:/uvm-1.2/src/base/uvm_component.svh(3090) @ 0: uvm_test_top [UVM/CFG/GET/DPR] get/set_config_* API has been deprecated. Use uvm_config_db instead.
# UVM_INFO base_test.sv(21) @ 0: uvm_test_top [ID] start_seq
# UVM_INFO base_test.sv(22) @ 0: uvm_test_top [count] count=0
# UVM_INFO sagent.sv(5) @ 0: uvm_test_top.e.mg [OVERRIDE] PERFORMING OVERRIDE
# UVM_INFO c:/uvm-1.2/src/base/uvm_report_server.svh(847) @ 0: reporter [UVM/REPORT/SERVER] 
 */
