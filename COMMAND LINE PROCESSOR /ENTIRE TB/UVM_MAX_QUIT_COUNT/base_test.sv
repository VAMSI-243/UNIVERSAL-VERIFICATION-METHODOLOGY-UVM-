class base_test extends uvm_test;
    `uvm_component_utils(base_test)
	`NEW_COMP

	function void build();
	    `uvm_info("ID","base_test",UVM_MEDIUM)
	endfunction
endclass	

class start_seq extends uvm_test;
	`uvm_component_utils(start_seq)
	`NEW_COMP

	function void build();
	   `uvm_info("ID","start_seq",UVM_NONE)
	endfunction
	
	task run_phase(uvm_phase phase);
		phase.raise_objection(this);
	   	`uvm_error("ID1","ERROR1")
	   	`uvm_error("ID2","ERROR2")
	   	`uvm_error("ID3","ERROR3")
	   	`uvm_error("ID4","ERROR4")
	   	`uvm_error("ID5","ERROR5")
		//here is given 5 printing messages but it will prit only 3 message and then end simulation because of MAX_QUIT_COUNT=3  when it reaches it ends		
		#2000; 
		phase.drop_objection(this);
	endtask

endclass
/* UVM_INFO @ 0: reporter [RNTST] Running test start_seq...
 UVM_INFO @ 0: reporter [TIMOUTSET] '+UVM_TIMEOUT=1000' provided on the command line is being applied.
 UVM_INFO @ 0: reporter [MAXQUITSET] '+UVM_MAX_QUIT_COUNT=3' provided on the command line is being applied.
 UVM_INFO base_test.sv(15) @ 0: uvm_test_top [ID] start_seq
 UVM_ERROR base_test.sv(20) @ 0: uvm_test_top [ID1] ERROR1
 UVM_ERROR base_test.sv(21) @ 0: uvm_test_top [ID2] ERROR2
 UVM_ERROR base_test.sv(22) @ 0: uvm_test_top [ID3] ERROR3
 UVM_INFO c:/uvm-1.2/src/base/uvm_report_server.svh(847) @ 0: reporter [UVM/REPORT/SERVER] 	
 */
