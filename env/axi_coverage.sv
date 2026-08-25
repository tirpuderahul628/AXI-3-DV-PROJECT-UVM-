class axi_coverage extends uvm_component;
  `uvm_component_utils(axi_coverage)

  real total_coverage;

  covergroup axi_covergroup with function sample(
    bit [31:0] awaddr,
    bit [31:0] araddr,
    bit [31:0] wdata,
    bit [31:0] rdata,
    bit        awvalid,
    bit        arvalid,
    bit        wvalid,
    bit        rready
  );
    option.per_instance = 1;

    cp1: coverpoint awaddr  { bins b1 = {[0:127]}; bins b2 = {[128:$]}; }
    cp2: coverpoint araddr  { bins b3 = {[0:127]}; bins b4 = {[128:$]}; }
    cp3: coverpoint wdata   { bins b5 = {[0:255]}; }
    cp4: coverpoint rdata   { bins b6 = {[0:255]}; }
    cp5: coverpoint awvalid { bins b7 = {0}; bins b8 = {1}; }
    cp6: coverpoint arvalid { bins b9 = {0}; bins b10 = {1}; }
    cp7: coverpoint wvalid  { bins b11 = {0}; bins b12 = {1}; }
    cp8: coverpoint rready  { bins b13 = {0}; bins b14 = {1}; }
  endgroup

  function new(string name = "axi_coverage", uvm_component parent = null);
    super.new(name, parent);
    axi_covergroup = new();
  endfunction

  virtual function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    total_coverage = axi_covergroup.get_inst_coverage();

    `uvm_info(get_type_name(), "==================================================", UVM_NONE)
    `uvm_info(get_type_name(), "             FUNCTIONAL COVERAGE REPORT           ", UVM_NONE)
    `uvm_info(get_type_name(), "==================================================", UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("  cp1 (awaddr)  Coverage : %0.2f %%", axi_covergroup.cp1.get_coverage()), UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("  cp2 (araddr)  Coverage : %0.2f %%", axi_covergroup.cp2.get_coverage()), UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("  cp3 (wdata)   Coverage : %0.2f %%", axi_covergroup.cp3.get_coverage()), UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("  cp4 (rdata)   Coverage : %0.2f %%", axi_covergroup.cp4.get_coverage()), UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("  cp5 (awvalid) Coverage : %0.2f %%", axi_covergroup.cp5.get_coverage()), UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("  cp6 (arvalid) Coverage : %0.2f %%", axi_covergroup.cp6.get_coverage()), UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("  cp7 (wvalid)  Coverage : %0.2f %%", axi_covergroup.cp7.get_coverage()), UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("  cp8 (rready)  Coverage : %0.2f %%", axi_covergroup.cp8.get_coverage()), UVM_NONE)
    `uvm_info(get_type_name(), "--------------------------------------------------", UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("  OVERALL COVERAGE       : %0.2f %%", total_coverage), UVM_NONE)
    `uvm_info(get_type_name(), "==================================================", UVM_NONE)
  endfunction

endclass