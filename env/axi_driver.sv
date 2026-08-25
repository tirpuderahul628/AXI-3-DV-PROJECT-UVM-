class axi_driver extends uvm_driver#(axi_trans);
  `uvm_component_utils(axi_driver)

  axi_trans tr;
  virtual axi_if intf;

  function new(string name = "axi_driver", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "intf", intf)) begin
      `uvm_fatal("[DRV]", "Interface access is not available")
    end
  endfunction

  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    forever begin
      seq_item_port.get_next_item(tr);
      run();
      seq_item_port.item_done();
    end
  endtask

  task run();
    if (intf.resetn == 1'b0)
      reset_task();
    else
      data_write_read();
  endtask

  task reset_task();
    `uvm_info("[DRV]", $sformatf("RESET=%0b", intf.resetn), UVM_LOW)
    intf.awaddr  <= 0;
    intf.awid    <= 0;
    intf.awsize  <= 0;
    intf.awlen   <= 0;
    intf.awburst <= 0;
    intf.awvalid <= 0;
    intf.wid     <= 0;
    intf.wvalid  <= 0;
    intf.wdata   <= 0;
    intf.wstrb   <= 0;
    intf.wlast   <= 0;
    intf.bid     <= 0;
    intf.bready  <= 0;
    intf.arvalid <= 0;
    intf.arid    <= 0;
    intf.arlen   <= 0;
    intf.arsize  <= 0;
    intf.araddr  <= 0;
    intf.arburst <= 0;
    intf.rid     <= 0;
    intf.rready  <= 0;
    @(posedge intf.clk);
  endtask

 task data_write_read();
  `uvm_info("[DRV]", "Write transaction started", UVM_LOW)
  @(posedge intf.clk);
  intf.awid    <= tr.id;
  intf.awlen   <= tr.awlen;
  intf.awsize  <= tr.awsize;
  intf.awaddr  <= tr.awaddr;
  intf.awburst <= tr.awburst;
  intf.awvalid <= 1'b1;

  do begin
    @(posedge intf.clk);
  end while (!intf.awready);
  intf.awvalid <= 1'b0;

  for (int i = 0; i <= tr.awlen; i++) begin
    intf.wvalid <= 1'b1;
    intf.wid    <= tr.id;
    intf.wdata  <= $urandom_range(100, 255);
    
    // Set wstrb dynamically based on transfer size
    case (tr.awsize)
      3'b000:  intf.wstrb <= 4'b0001; // 1 byte transfer
      3'b001:  intf.wstrb <= 4'b0011; // 2 bytes transfer
      3'b010:  intf.wstrb <= 4'b1111; // 4 bytes transfer
      default: intf.wstrb <= 4'b1111;
    endcase

    intf.wlast  <= (i == tr.awlen);
    do begin
      @(posedge intf.clk);
    end while (!intf.wready);
  end
  intf.wvalid <= 1'b0;
  intf.wlast  <= 1'b0;

  intf.bready <= 1'b1;
  do begin
    @(posedge intf.clk);
  end while (!intf.bvalid);
  intf.bready <= 1'b0;
  `uvm_info("[DRV]", "Write transaction completed", UVM_LOW)

  @(posedge intf.clk);
  `uvm_info("[DRV]", "Read transaction started", UVM_LOW)
  intf.arid    <= tr.id;
  intf.arlen   <= tr.arlen;
  intf.arsize  <= tr.arsize;
  intf.araddr  <= tr.araddr;
  intf.arburst <= tr.arburst;
  intf.arvalid <= 1'b1;
  intf.rready  <= 1'b1;

  do begin
    @(posedge intf.clk);
  end while (!intf.arready);
  intf.arvalid <= 1'b0;

  while (1) begin
    @(posedge intf.clk);
    if (intf.rvalid && intf.rready && intf.rlast) break;
  end
  intf.rready <= 1'b0;
  `uvm_info("[DRV]", "Read transaction completed", UVM_LOW)
endtask
endclass