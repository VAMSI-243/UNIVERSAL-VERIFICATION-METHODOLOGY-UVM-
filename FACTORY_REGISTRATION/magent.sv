class magent extends uvm_agent;
    `uvm_component_utils(magent)
    `NEW_COMP
    sqr s;
    function void build();
    s=sqr::type_id::create("s",this);
    endfunction

endclass

