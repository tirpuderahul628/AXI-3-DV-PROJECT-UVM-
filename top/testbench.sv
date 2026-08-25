`include "uvm_macros.svh"
import uvm_pkg::*;
`include "axi_interface.sv"
`include "axi_pkg.sv"
import axi_package::*;

module top_file;
  axi_if intf();

  axi_slave dut (
    .clk     (intf.clk),
    .resetn  (intf.resetn),
    .awid    (intf.awid),
    .awaddr  (intf.awaddr),
    .awlen   (intf.awlen),
    .awsize  (intf.awsize),
    .awburst (intf.awburst),
    .awvalid (intf.awvalid),
    .awready (intf.awready),
    .wid     (intf.wid),
    .wdata   (intf.wdata),
    .wstrb   (intf.wstrb),
    .wlast   (intf.wlast),
    .wvalid  (intf.wvalid),
    .wready  (intf.wready),
    .bid     (intf.bid),
    .bresp   (intf.bresp),
    .bvalid  (intf.bvalid),
    .bready  (intf.bready),
    .arid    (intf.arid),
    .araddr  (intf.araddr),
    .arlen   (intf.arlen),
    .arsize  (intf.arsize),
    .arburst (intf.arburst),
    .arvalid (intf.arvalid),
    .arready (intf.arready),
    .rid     (intf.rid),
    .rdata   (intf.rdata),
    .rresp   (intf.rresp),
    .rvalid  (intf.rvalid),
    .rlast   (intf.rlast),
    .rready  (intf.rready)
  );

  always #5 intf.clk = ~intf.clk;

  initial begin
    intf.clk    = 0;
    intf.resetn = 1'b0;
    #40 intf.resetn = 1'b1;
  end

  initial begin
    uvm_config_db#(virtual axi_if)::set(null, "*", "intf", intf);
    run_test("axi_all_tests");
  end

  assign intf.next_addrwr = dut.nextaddr;
  assign intf.next_addrrd = dut.rdnextaddr;
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars();
  end
endmodule