class base_seq extends uvm_sequence#(seq_item);
   `uvm_object_utils(base_seq)
   `NEW_OBJ
   uvm_phase phase;
   
   task pre_body;
       phase=get_starting_phase();
       if(phase!=null)begin
            phase.raise_objection(this);
            phase.phase_done.set_drain_time(this,100);
       end
   endtask
   
   task post_body;
       if(phase!=null)begin
            phase.raise_objection(this);
       end
   endtask
endclass

class wr_seq extends base_seq;
   `uvm_object_utils(wr_seq)
   `NEW_OBJ
   task body();
       `uvm_do(req) 
   endtask
endclass
