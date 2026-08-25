class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)

  uvm_tlm_analysis_fifo#(axi_trans) s_fifo;
  axi_trans    tr;
  axi_coverage cov;
  bit [7:0]    mem[128];
  bit [31:0]   local_rdata;

  // Test Case & Beat Counters
  int test_pass_count    = 0;
  int test_fail_count    = 0;
  int total_beats_passed = 0;
  int total_beats_failed = 0;
  bit current_test_failed = 0;

  function new(string name = "axi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
    s_fifo = new("s_fifo", this);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    cov = axi_coverage::type_id::create("cov", this);
  endfunction

  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    forever begin
      s_fifo.get(tr);
      check_data();
      cov.axi_covergroup.sample(tr.awaddr, tr.araddr, tr.wdata, tr.rdata, tr.awvalid, tr.arvalid, tr.wvalid, tr.rready);
    end
  endtask

  task check_data();
    // 1. Check Write Transactions
    if (tr.wvalid && tr.wready) begin
      if (tr.awaddr < 128) begin
        if (tr.wstrb[0]) mem[tr.awaddr]     = tr.wdata[7:0];
        if (tr.wstrb[1]) mem[tr.awaddr + 1] = tr.wdata[15:8];
        if (tr.wstrb[2]) mem[tr.awaddr + 2] = tr.wdata[23:16];
        if (tr.wstrb[3]) mem[tr.awaddr + 3] = tr.wdata[31:24];
      end
    end

    // 2. Check Write Response (BRESP for SLVERR)
    if (tr.bvalid && tr.bready) begin
      if (tr.awaddr >= 128) begin
        if (tr.bresp == 2'b11) begin
          `uvm_info("[SCO]", $sformatf("PASS (SLVERR EXPECTED) awaddr=%0d bresp=%0b", tr.awaddr, tr.bresp), UVM_LOW)
          total_beats_passed++;
        end else begin
          `uvm_error("[SCO]", $sformatf("FAIL (SLVERR EXPECTED) awaddr=%0d bresp=%0b", tr.awaddr, tr.bresp))
          total_beats_failed++;
          current_test_failed = 1'b1;
        end
      end
    end

    // 3. Check Read Transactions & Response (RRESP)
    if (tr.rvalid && tr.rready) begin
      if (tr.araddr >= 128) begin
        if (tr.rresp == 2'b11) begin
          `uvm_info("[SCO]", $sformatf("PASS (SLVERR EXPECTED) araddr=%0d rresp=%0b rdata=%0h", tr.araddr, tr.rresp, tr.rdata), UVM_LOW)
          total_beats_passed++;
        end else begin
          `uvm_error("[SCO]", $sformatf("FAIL (SLVERR EXPECTED) araddr=%0d rresp=%0b", tr.araddr, tr.rresp))
          total_beats_failed++;
          current_test_failed = 1'b1;
        end
      end else begin
        case (tr.arsize)
          3'b000: local_rdata = {24'b0, mem[tr.araddr]};
          3'b001: local_rdata = {16'b0, mem[tr.araddr + 1], mem[tr.araddr]};
          3'b010: local_rdata = {mem[tr.araddr + 3], mem[tr.araddr + 2], mem[tr.araddr + 1], mem[tr.araddr]};
          default: local_rdata = 0;
        endcase

        if (tr.rdata == local_rdata && tr.rresp == 2'b00) begin
          `uvm_info("[SCO]", $sformatf("PASS araddr=%0d rdata=%0h <==> sco.rdata=%0h", tr.araddr, tr.rdata, local_rdata), UVM_LOW)
          total_beats_passed++;
        end else begin
          `uvm_error("[SCO]", $sformatf("FAIL araddr=%0d rdata=%0h <==> sco.rdata=%0h", tr.araddr, tr.rdata, local_rdata))
          total_beats_failed++;
          current_test_failed = 1'b1;
        end
      end

      // 4. Test Case Boundary Evaluation at rlast
      if (tr.rlast) begin
        if (!current_test_failed) begin
          test_pass_count++;
        end else begin
          test_fail_count++;
        end
        current_test_failed = 1'b0; // Reset flag for next sequence
      end
      $display("------------------------------------------------------------------");
    end
  endtask

  virtual function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info(get_type_name(), "==================================================", UVM_NONE)
    `uvm_info(get_type_name(), "              SCOREBOARD FINAL REPORT             ", UVM_NONE)
    `uvm_info(get_type_name(), "==================================================", UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("  TOTAL TEST CASES PASSED : %0d / 34", test_pass_count), UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("  TOTAL TEST CASES FAILED : %0d / 34", test_fail_count), UVM_NONE)
    `uvm_info(get_type_name(), "--------------------------------------------------", UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("  TOTAL DATA BEATS CHECKED: %0d", (total_beats_passed + total_beats_failed)), UVM_NONE)
    `uvm_info(get_type_name(), "==================================================", UVM_NONE)
    
    if (test_fail_count == 0 && test_pass_count == 34) begin
      `uvm_info(get_type_name(), "  STATUS: ALL 34 TEST CASES PASSED SUCCESSFULLY   ", UVM_NONE)
    end else if (test_pass_count == 0 && test_fail_count == 0) begin
      `uvm_warning(get_type_name(), "  STATUS: NO SEQUENCES EVALUATED                  ")
    end else begin
      `uvm_error(get_type_name(), "  STATUS: TEST SUITE FAILED WITH MISMATCHES       ")
    end
    `uvm_info(get_type_name(), "==================================================", UVM_NONE)
  endfunction

endclass