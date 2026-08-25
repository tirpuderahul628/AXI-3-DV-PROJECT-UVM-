`include "uvm_macros.svh"
import uvm_pkg::*;

class axi_trans extends uvm_sequence_item;
  `uvm_object_utils(axi_trans)

  rand bit [3:0]  id;
  bit             clk, resetn;
  
  bit [3:0]       awid;
  rand bit [31:0] awaddr;
  rand bit [3:0]  awlen;
  rand bit [2:0]  awsize;
  rand bit [1:0]  awburst;
  bit             awvalid, awready;
  
  bit [3:0]       wid;
  rand bit [31:0] wdata;
  rand bit [3:0]  wstrb;
  rand bit        wlast;
  bit             wvalid, wready;
  
  bit [3:0]       bid;
  bit [1:0]       bresp;
  bit             bvalid, bready;
  
  bit [3:0]       arid;
  rand bit [31:0] araddr;
  rand bit [3:0]  arlen;
  rand bit [2:0]  arsize;
  rand bit [1:0]  arburst;
  bit             arvalid, arready;
  
  bit [3:0]       rid;
  bit [31:0]      rdata;
  bit [1:0]       rresp;
  bit             rvalid, rlast, rready;

  constraint addr_range { soft awaddr inside {[0:127]}; soft araddr inside {[0:127]}; }
  constraint burst_range { arburst == awburst; }
  constraint id_range    { soft arid == id; wid == id; awid == id; bid == id; rid == id; }

  function new(string name = "axi_trans");
    super.new(name);
  endfunction
endclass