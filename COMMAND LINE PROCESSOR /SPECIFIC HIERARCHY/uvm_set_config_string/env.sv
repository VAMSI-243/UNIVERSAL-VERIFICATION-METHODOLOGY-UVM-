class env extends uvm_env;
    `uvm_component_utils(env)
    `NEW_COMP
    magent mg;
    sagent sg;
    function void build();
        mg=magent::type_id::create("mg",this);
        sg=sagent::type_id::create("sg",this);
    endfunction
endclass
