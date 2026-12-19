class base_test extends uvm_test;
    `uvm_component_utils(base_test)
    `NEW_COMP 
    function void build();
	super.build();
	`uvm_info("build","1",UVM_MEDIUM)
    endfunction

    function void connect();
	super.connect();
	`uvm_info("connect","2",UVM_LOW)
    endfunction

    function void end_of_elaboration();
	    super.end_of_elaboration();
	`uvm_info("end_of_elaboration","3",UVM_NONE)
    endfunction

    function void start_of_simulation();
	super.start_of_simulation();
	`uvm_info("start_of_simulation","4",UVM_DEBUG)
    endfunction

    function void extract();
	super.extract();
	`uvm_info("extract","6",UVM_LOW)
    endfunction

    function void report();
	super.report();
	`uvm_info("report","8",UVM_HIGH)
    endfunction

    function void check();
	super.check();
	`uvm_info("check","7",UVM_FULL)
    endfunction

    function void final_phase(uvm_phase phase);
    	`uvm_info("FINAL", "Final phase executed", UVM_NONE)
    endfunction
    task run_phase(uvm_phase phase);
	set_report_severity_override(UVM_INFO,UVM_ERROR);
	`uvm_info("RUN","5",UVM_DEBUG)
	super.run_phase(phase);
	phase.raise_objection(this);
	phase.phase_done.set_drain_time(this,500);
	phase.drop_objection(this);
    endtask
endclass
