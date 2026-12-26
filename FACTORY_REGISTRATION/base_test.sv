class base_test extends uvm_test;
    `uvm_component_utils(base_test)
	`NEW_COMP
    env e;
	function void build();
	    `uvm_info("ID","base_test",UVM_MEDIUM)
        e=env::type_id::create("e",this);
	endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        phase.raise_objection(this);
        phase.phase_done.set_drain_time(this,100);
        phase.drop_objection(this);
    endtask
endclass	

class start_seq extends base_test;
	`uvm_component_utils(start_seq)
	`NEW_COMP
    wr_seq seq;
	function void build();
        super.build();
	    `uvm_info("ID","start_seq",UVM_NONE)
        seq=wr_seq::type_id::create("seq");
	endfunction
    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        seq.start(e.mg.s);
    endtask
endclass	

