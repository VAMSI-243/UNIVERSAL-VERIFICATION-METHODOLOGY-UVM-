class env extends uvm_env;
    `uvm_component_utils(env)
    `NEW_COMP
    magent mg;
    function void build();
        mg=magent::type_id::create("mg",this);
    endfunction
endclass
