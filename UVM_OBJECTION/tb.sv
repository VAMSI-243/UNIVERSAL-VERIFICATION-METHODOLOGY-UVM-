`include "uvm_pkg.sv"
import uvm_pkg::*;
`include "objection.sv"
module top;
    initial begin
        run_test("test");
    end
endmodule
