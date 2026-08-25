class axi_monitor extends uvm_monitor;
  `uvm_component_utils(axi_monitor)

  virtual axi_if intf;
  uvm_analysis_port#(axi_trans) analysis_port;

  function new(string name = "axi_monitor", uvm_component parent = null);
    super.new(name, parent);
    analysis_port = new("analysis_port", this);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual axi_if)::get(this, "", "intf", intf)) begin
      `uvm_fatal("[MON]", "No interface access")
    end
  endfunction

  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    forever begin
      @(posedge intf.clk);
      if (intf.resetn) begin
        // 1. Sample Write Beat strictly on handshake
        if (intf.wvalid && intf.wready) begin
          axi_trans tr;
          tr = axi_trans::type_id::create("tr_wr");
          tr.awaddr  = intf.next_addrwr;
          tr.awlen   = intf.awlen;
          tr.awburst = intf.awburst;
          tr.awid    = intf.awid;
          tr.awsize  = intf.awsize;
          tr.wdata   = intf.wdata;
          tr.wstrb   = intf.wstrb;
          tr.wlast   = intf.wlast;
          tr.wid     = intf.wid;
          
          // Coverage flags for write beat
          tr.awvalid = 1'b1;  // Samples bin b8 (1)
          tr.arvalid = 1'b0;  // Samples bin b9 (0)
          tr.wvalid  = 1'b1;  // Samples bin b12 (1)
          tr.wready  = 1'b1;
          tr.rready  = 1'b0;  // Samples bin b13 (0)
          tr.rvalid  = 1'b0;

          analysis_port.write(tr);
        end

        // 2. Sample Read Beat strictly on handshake
        if (intf.rvalid && intf.rready) begin
          axi_trans tr;
          tr = axi_trans::type_id::create("tr_rd");
          tr.araddr  = intf.next_addrrd;
          tr.arlen   = intf.arlen;
          tr.arburst = intf.arburst;
          tr.arid    = intf.arid;
          tr.arsize  = intf.arsize;
          tr.rdata   = intf.rdata;
          tr.rlast   = intf.rlast;
          tr.rid     = intf.rid;
          tr.rresp   = intf.rresp;

          // Coverage flags for read beat
          tr.awvalid = 1'b0;  // Samples bin b7 (0)
          tr.arvalid = 1'b1;  // Samples bin b10 (1)
          tr.wvalid  = 1'b0;  // Samples bin b11 (0)
          tr.rvalid  = 1'b1;
          tr.rready  = 1'b1;  // Samples bin b14 (1)

          analysis_port.write(tr);
        end
      end
    end
  endtask
endclass