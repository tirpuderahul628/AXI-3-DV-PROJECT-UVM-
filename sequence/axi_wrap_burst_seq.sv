
// 25. WRAP 4 Beats, 1 Byte (Wrap Boundary = 4 Bytes)
class wrap4_1byte_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(wrap4_1byte_seq)
  axi_trans tr;

  function new(string name = "wrap4_1byte_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "wrap4_1byte_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 3;
    tr.arlen   = 3;
    tr.awsize  = 0;
    tr.arsize  = 0;
    tr.awburst = 2;
    tr.arburst = 2;
    tr.awaddr  = 2;
    tr.araddr  = 2;
    finish_item(tr);
    `uvm_info(get_type_name(), "wrap4_1byte_seq has ended", UVM_LOW)
  endtask
endclass

// 26. WRAP 8 Beats, 1 Byte (Wrap Boundary = 8 Bytes)
class wrap8_1byte_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(wrap8_1byte_seq)
  axi_trans tr;

  function new(string name = "wrap8_1byte_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "wrap8_1byte_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 7;
    tr.arlen   = 7;
    tr.awsize  = 0;
    tr.arsize  = 0;
    tr.awburst = 2;
    tr.arburst = 2;
    tr.awaddr  = 5;
    tr.araddr  = 5;
    finish_item(tr);
    `uvm_info(get_type_name(), "wrap8_1byte_seq has ended", UVM_LOW)
  endtask
endclass

// 27. WRAP 16 Beats, 1 Byte (Wrap Boundary = 16 Bytes)
class wrap16_1byte_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(wrap16_1byte_seq)
  axi_trans tr;

  function new(string name = "wrap16_1byte_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "wrap16_1byte_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 15;
    tr.arlen   = 15;
    tr.awsize  = 0;
    tr.arsize  = 0;
    tr.awburst = 2;
    tr.arburst = 2;
    tr.awaddr  = 12;
    tr.araddr  = 12;
    finish_item(tr);
    `uvm_info(get_type_name(), "wrap16_1byte_seq has ended", UVM_LOW)
  endtask
endclass

// 28. WRAP 4 Beats, 2 Bytes (Wrap Boundary = 8 Bytes)
class wrap4_2bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(wrap4_2bytes_seq)
  axi_trans tr;

  function new(string name = "wrap4_2bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "wrap4_2bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 3;
    tr.arlen   = 3;
    tr.awsize  = 1;
    tr.arsize  = 1;
    tr.awburst = 2;
    tr.arburst = 2;
    tr.awaddr  = 6;
    tr.araddr  = 6;
    finish_item(tr);
    `uvm_info(get_type_name(), "wrap4_2bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 29. WRAP 8 Beats, 2 Bytes (Wrap Boundary = 16 Bytes)
class wrap8_2bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(wrap8_2bytes_seq)
  axi_trans tr;

  function new(string name = "wrap8_2bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "wrap8_2bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 7;
    tr.arlen   = 7;
    tr.awsize  = 1;
    tr.arsize  = 1;
    tr.awburst = 2;
    tr.arburst = 2;
    tr.awaddr  = 10;
    tr.araddr  = 10;
    finish_item(tr);
    `uvm_info(get_type_name(), "wrap8_2bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 30. WRAP 16 Beats, 2 Bytes (Wrap Boundary = 32 Bytes)
class wrap16_2bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(wrap16_2bytes_seq)
  axi_trans tr;

  function new(string name = "wrap16_2bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "wrap16_2bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 15;
    tr.arlen   = 15;
    tr.awsize  = 1;
    tr.arsize  = 1;
    tr.awburst = 2;
    tr.arburst = 2;
    tr.awaddr  = 24;
    tr.araddr  = 24;
    finish_item(tr);
    `uvm_info(get_type_name(), "wrap16_2bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 31. WRAP 4 Beats, 4 Bytes (Wrap Boundary = 16 Bytes)
class wrap4_4bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(wrap4_4bytes_seq)
  axi_trans tr;

  function new(string name = "wrap4_4bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "wrap4_4bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 3;
    tr.arlen   = 3;
    tr.awsize  = 2;
    tr.arsize  = 2;
    tr.awburst = 2;
    tr.arburst = 2;
    tr.awaddr  = 12;
    tr.araddr  = 12;
    finish_item(tr);
    `uvm_info(get_type_name(), "wrap4_4bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 32. WRAP 8 Beats, 4 Bytes (Wrap Boundary = 32 Bytes)
class wrap8_4bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(wrap8_4bytes_seq)
  axi_trans tr;

  function new(string name = "wrap8_4bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "wrap8_4bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 7;
    tr.arlen   = 7;
    tr.awsize  = 2;
    tr.arsize  = 2;
    tr.awburst = 2;
    tr.arburst = 2;
    tr.awaddr  = 24;
    tr.araddr  = 24;
    finish_item(tr);
    `uvm_info(get_type_name(), "wrap8_4bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 33. WRAP 16 Beats, 4 Bytes (Wrap Boundary = 64 Bytes)
class wrap16_4bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(wrap16_4bytes_seq)
  axi_trans tr;

  function new(string name = "wrap16_4bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "wrap16_4bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 15;
    tr.arlen   = 15;
    tr.awsize  = 2;
    tr.arsize  = 2;
    tr.awburst = 2;
    tr.arburst = 2;
    tr.awaddr  = 48;
    tr.araddr  = 48;
    finish_item(tr);
    `uvm_info(get_type_name(), "wrap16_4bytes_seq has ended", UVM_LOW)
  endtask
endclass
