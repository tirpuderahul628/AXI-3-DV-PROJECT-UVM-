
// 13. INCR 1 Beat, 1 Byte
class incr1_1byte_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(incr1_1byte_seq)
  axi_trans tr;

  function new(string name = "incr1_1byte_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "incr1_1byte_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 0;
    tr.arlen   = 0;
    tr.awsize  = 0;
    tr.arsize  = 0;
    tr.awburst = 1;
    tr.arburst = 1;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "incr1_1byte_seq has ended", UVM_LOW)
  endtask
endclass

// 14. INCR 4 Beats, 1 Byte
class incr4_1byte_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(incr4_1byte_seq)
  axi_trans tr;

  function new(string name = "incr4_1byte_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "incr4_1byte_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 3;
    tr.arlen   = 3;
    tr.awsize  = 0;
    tr.arsize  = 0;
    tr.awburst = 1;
    tr.arburst = 1;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "incr4_1byte_seq has ended", UVM_LOW)
  endtask
endclass

// 15. INCR 8 Beats, 1 Byte
class incr8_1byte_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(incr8_1byte_seq)
  axi_trans tr;

  function new(string name = "incr8_1byte_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "incr8_1byte_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 7;
    tr.arlen   = 7;
    tr.awsize  = 0;
    tr.arsize  = 0;
    tr.awburst = 1;
    tr.arburst = 1;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "incr8_1byte_seq has ended", UVM_LOW)
  endtask
endclass

// 16. INCR 16 Beats, 1 Byte
class incr16_1byte_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(incr16_1byte_seq)
  axi_trans tr;

  function new(string name = "incr16_1byte_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "incr16_1byte_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 15;
    tr.arlen   = 15;
    tr.awsize  = 0;
    tr.arsize  = 0;
    tr.awburst = 1;
    tr.arburst = 1;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "incr16_1byte_seq has ended", UVM_LOW)
  endtask
endclass

// 17. INCR 1 Beat, 2 Bytes
class incr1_2bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(incr1_2bytes_seq)
  axi_trans tr;

  function new(string name = "incr1_2bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "incr1_2bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 0;
    tr.arlen   = 0;
    tr.awsize  = 1;
    tr.arsize  = 1;
    tr.awburst = 1;
    tr.arburst = 1;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "incr1_2bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 18. INCR 4 Beats, 2 Bytes
class incr4_2bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(incr4_2bytes_seq)
  axi_trans tr;

  function new(string name = "incr4_2bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "incr4_2bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 3;
    tr.arlen   = 3;
    tr.awsize  = 1;
    tr.arsize  = 1;
    tr.awburst = 1;
    tr.arburst = 1;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "incr4_2bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 19. INCR 8 Beats, 2 Bytes
class incr8_2bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(incr8_2bytes_seq)
  axi_trans tr;

  function new(string name = "incr8_2bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "incr8_2bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 7;
    tr.arlen   = 7;
    tr.awsize  = 1;
    tr.arsize  = 1;
    tr.awburst = 1;
    tr.arburst = 1;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "incr8_2bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 20. INCR 16 Beats, 2 Bytes
class incr16_2bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(incr16_2bytes_seq)
  axi_trans tr;

  function new(string name = "incr16_2bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "incr16_2bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 15;
    tr.arlen   = 15;
    tr.awsize  = 1;
    tr.arsize  = 1;
    tr.awburst = 1;
    tr.arburst = 1;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "incr16_2bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 21. INCR 1 Beat, 4 Bytes
class incr1_4bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(incr1_4bytes_seq)
  axi_trans tr;

  function new(string name = "incr1_4bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "incr1_4bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 0;
    tr.arlen   = 0;
    tr.awsize  = 2;
    tr.arsize  = 2;
    tr.awburst = 1;
    tr.arburst = 1;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "incr1_4bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 22. INCR 4 Beats, 4 Bytes
class incr4_4bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(incr4_4bytes_seq)
  axi_trans tr;

  function new(string name = "incr4_4bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "incr4_4bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 3;
    tr.arlen   = 3;
    tr.awsize  = 2;
    tr.arsize  = 2;
    tr.awburst = 1;
    tr.arburst = 1;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "incr4_4bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 23. INCR 8 Beats, 4 Bytes
class incr8_4bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(incr8_4bytes_seq)
  axi_trans tr;

  function new(string name = "incr8_4bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "incr8_4bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 7;
    tr.arlen   = 7;
    tr.awsize  = 2;
    tr.arsize  = 2;
    tr.awburst = 1;
    tr.arburst = 1;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "incr8_4bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 24. INCR 16 Beats, 4 Bytes
class incr16_4bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(incr16_4bytes_seq)
  axi_trans tr;

  function new(string name = "incr16_4bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "incr16_4bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 15;
    tr.arlen   = 15;
    tr.awsize  = 2;
    tr.arsize  = 2;
    tr.awburst = 1;
    tr.arburst = 1;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "incr16_4bytes_seq has ended", UVM_LOW)
  endtask
endclass
