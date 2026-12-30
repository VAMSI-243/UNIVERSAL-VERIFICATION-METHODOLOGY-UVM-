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
        uvm_config_db#(int)::set(this,"e.mg","COUNT",10);
	endfunction
endclass	



// uvm_config_db set the variable are any type of data to the data base  and those whose have access they can only use that data others are not allowed 
//but resource db who have 2 keys they can access that data that is the diff b|w both
//# UVM_INFO base_test.sv(21) @ 0: uvm_test_top [ID] start_seq
//# UVM_INFO base_test.sv(22) @ 0: uvm_test_top [count] count=0
//# UVM_INFO magent.sv(8) @ 0: uvm_test_top.e.mg [MAGENT] UVM_NONE
//# UVM_INFO magent.sv(10) @ 0: uvm_test_top.e.mg [count] count=10
//# UVM_INFO sagent.sv(6) @ 0: uvm_test_top.e.sg [SAGENT] UVM_DEBUG
//# UVM_INFO sagent.sv(8) @ 0: uvm_test_top.e.sg [count] count=0
