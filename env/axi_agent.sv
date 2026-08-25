
class axi_agent extends uvm_agent;
  `uvm_component_utils(axi_agent)

  axi_driver    drv;
  axi_monitor   mon;
  uvm_sequencer#(axi_trans) sqr;

  function new(string name = "axi_agent", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    drv = axi_driver::type_id::create("drv", this);
    mon = axi_monitor::type_id::create("mon", this);
    sqr = uvm_sequencer#(axi_trans)::type_id::create("sqr", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    drv.seq_item_port.connect(sqr.seq_item_export);
  endfunction
endclass