class test extends uvm_test;
    `uvm_component_utils(test)
    function new(string name="test",uvm_component parent);
        super.new(name,parent);
    endfunction
    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        phase.raise_objection(this);
        phase.phase_done.set_drain_time(this,100);
        phase.drop_objection(this);
    endtask

endclass


