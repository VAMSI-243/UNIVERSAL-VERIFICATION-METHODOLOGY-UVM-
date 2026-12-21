class base_test extends uvm_test;
    `uvm_component_utils(base_test)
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
	    `uvm_info("ID","start_seq",UVM_NONE)
	    `uvm_info("ID","UVM_NONE",UVM_NONE)
	    `uvm_info("ID1","UVM_LOW",UVM_LOW);
	    `uvm_info("ID2","UVM_MEDIUM",UVM_MEDIUM);
	    `uvm_info("ID3","UVM_HIGH",UVM_HIGH);
	    `uvm_info("ID4","UVM_FULL",UVM_FULL);
	    `uvm_info("ID5","UVM_DEBUG",UVM_DEBUG)
	endfunction
endclass	

//it will make entire tb as low then specific hierarchy only change the verbosity ,when i make build it makes all  from build to final all the phases  ,if i use rrun phase fro that only change the verbosity

#UVM_INFO @ 0: reporter [RNTST] Running test start_seq...
# UVM_INFO base_test.sv(17) @ 0: uvm_test_top [ID] start_seq
# UVM_INFO base_test.sv(18) @ 0: uvm_test_top [ID] UVM_NONE
# UVM_INFO base_test.sv(19) @ 0: uvm_test_top [ID1] UVM_LOW
# UVM_INFO magent.sv(5) @ 0: uvm_test_top.e.mg [MAGENT] UVM_NONE
# UVM_INFO magent.sv(6) @ 0: uvm_test_top.e.mg [MAGENT1] UVM_LOW
# UVM_INFO magent.sv(7) @ 0: uvm_test_top.e.mg [MAGENT2] UVM_MEDIUM
# UVM_INFO magent.sv(8) @ 0: uvm_test_top.e.mg [MAGENT3] UVM_HIGH
# UVM_INFO sagent.sv(5) @ 0: uvm_test_top.e.sg [SAGENT] UVM_NONE
# UVM_INFO sagent.sv(6) @ 0: uvm_test_top.e.sg [SAGENT1] UVM_LOW
# UVM_INFO magent.sv(14) @ 0: uvm_test_top.e.mg [RID] UVM_NONE
# UVM_INFO magent.sv(15) @ 0: uvm_test_top.e.mg [RID1] UVM_LOW
# UVM_INFO magent.sv(16) @ 0: uvm_test_top.e.mg [RID2] UVM_MEDIUM
# UVM_INFO magent.sv(17) @ 0: uvm_test_top.e.mg [RID3] UVM_HIGH
# UVM_INFO magent.sv(23) @ 0: uvm_test_top.e.mg [MAREPORT] UVM_NONE
# UVM_INFO magent.sv(24) @ 0: uvm_test_top.e.mg [MAREPORT] UVM_LOW
# UVM_INFO magent.sv(25) @ 0: uvm_test_top.e.mg [MAREPORT] UVM_MEDIUM
# UVM_INFO magent.sv(26) @ 0: uvm_test_top.e.mg [MAREPORT] UVM_HIGH

