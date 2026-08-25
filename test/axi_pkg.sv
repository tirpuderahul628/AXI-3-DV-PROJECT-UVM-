package axi_package;
  `include "uvm_macros.svh"
  import uvm_pkg::*;
  `include "axi_transaction.sv"
  `include "axi_driver.sv"
  `include "axi_monitor.sv"
  `include "axi_agent.sv"
  `include "axi_coverage.sv"
  `include "axi_scoreboard.sv"
  `include "axi_env.sv"
/////////////////////////////////
  `include "axi_fixed_burst_seq.sv"
  `include "axi_incr_burst_seq.sv"
  `include "axi_wrap_burst_seq.sv"
  `include "axi_slverr_seq.sv"
////////////////////////////////
  `include "axi_test_collection.sv"
endpackage