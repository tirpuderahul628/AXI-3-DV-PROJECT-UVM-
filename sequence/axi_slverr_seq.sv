class slverr_wr_rd_sequence extends uvm_sequence#(axi_trans);
  `uvm_object_utils(slverr_wr_rd_sequence)
  axi_trans tr;

  function new(string name = "slverr_wr_rd_sequence");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info("slverr_seq", "slverr_wr_rd_sequence has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 15;
    tr.arlen   = 15;
    tr.awaddr  = 150;
    tr.araddr  = 150;
    tr.awsize  = 2;
    tr.arsize  = 2;
    tr.arburst = 2;
    tr.awburst = 2;
    finish_item(tr);
    `uvm_info("slverr_seq", "slverr_wr_rd_sequence has ended", UVM_LOW)
  endtask
endclass