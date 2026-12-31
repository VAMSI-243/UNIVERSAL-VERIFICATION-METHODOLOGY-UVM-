typedef enum bit[1:0]{STRING , INTEGER , ENUM , BYTE} data_type;
class my_obj extends uvm_sequence_item;
    rand data_type data_t;
    rand bit[31:0]data;
    rand bit[31:0]addr;
  function new(string name="my_obj");
      super.new(name);
    endfunction
    `uvm_object_utils_begin(my_obj)
    `uvm_field_enum(data_type,data_t,UVM_ALL_ON)
    `uvm_field_int(data,UVM_ALL_ON)
    `uvm_field_int(addr,UVM_ALL_ON)
    `uvm_object_utils_end
endclass

module top;
    my_obj obj;
    initial begin
        obj=new();
      	obj.randomize();
        obj.print();
    end
endmodule

-------------------------------------
Name      Type       Size  Value     
-------------------------------------
my_obj    my_obj     -     @336      
  data_t  data_type  2     INTEGER   
  data    integral   32    'ha1098c6c
  addr    integral   32    'ha13af8a7
-------------------------------------
