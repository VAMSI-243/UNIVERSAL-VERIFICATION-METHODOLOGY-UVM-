`include "uvm_pkg.sv"
import uvm_pkg::*;
`include "common.sv"
`include "magent.sv"
`include "sagent.sv"
`include "env.sv"
`include "base_test.sv"
module top;
    initial begin
    	run_test("base_test");
    end
endmodule
