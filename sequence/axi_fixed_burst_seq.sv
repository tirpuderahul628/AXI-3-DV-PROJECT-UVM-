// 1. FIXED 1 Beat, 1 Byte
class fixed1_1byte_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(fixed1_1byte_seq)
  axi_trans tr;

  function new(string name = "fixed1_1byte_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "fixed1_1byte_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 0;
    tr.arlen   = 0;
    tr.awsize  = 0;
    tr.arsize  = 0;
    tr.awburst = 0;
    tr.arburst = 0;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "fixed1_1byte_seq has ended", UVM_LOW)
  endtask
endclass

// 2. FIXED 4 Beats, 1 Byte
class fixed4_1byte_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(fixed4_1byte_seq)
  axi_trans tr;

  function new(string name = "fixed4_1byte_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "fixed4_1byte_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 3;
    tr.arlen   = 3;
    tr.awsize  = 0;
    tr.arsize  = 0;
    tr.awburst = 0;
    tr.arburst = 0;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "fixed4_1byte_seq has ended", UVM_LOW)
  endtask
endclass

// 3. FIXED 8 Beats, 1 Byte
class fixed8_1byte_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(fixed8_1byte_seq)
  axi_trans tr;

  function new(string name = "fixed8_1byte_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "fixed8_1byte_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 7;
    tr.arlen   = 7;
    tr.awsize  = 0;
    tr.arsize  = 0;
    tr.awburst = 0;
    tr.arburst = 0;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "fixed8_1byte_seq has ended", UVM_LOW)
  endtask
endclass

// 4. FIXED 16 Beats, 1 Byte
class fixed16_1byte_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(fixed16_1byte_seq)
  axi_trans tr;

  function new(string name = "fixed16_1byte_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "fixed16_1byte_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 15;
    tr.arlen   = 15;
    tr.awsize  = 0;
    tr.arsize  = 0;
    tr.awburst = 0;
    tr.arburst = 0;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "fixed16_1byte_seq has ended", UVM_LOW)
  endtask
endclass

// 5. FIXED 1 Beat, 2 Bytes
class fixed1_2bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(fixed1_2bytes_seq)
  axi_trans tr;

  function new(string name = "fixed1_2bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "fixed1_2bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 0;
    tr.arlen   = 0;
    tr.awsize  = 1;
    tr.arsize  = 1;
    tr.awburst = 0;
    tr.arburst = 0;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "fixed1_2bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 6. FIXED 4 Beats, 2 Bytes
class fixed4_2bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(fixed4_2bytes_seq)
  axi_trans tr;

  function new(string name = "fixed4_2bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "fixed4_2bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 3;
    tr.arlen   = 3;
    tr.awsize  = 1;
    tr.arsize  = 1;
    tr.awburst = 0;
    tr.arburst = 0;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "fixed4_2bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 7. FIXED 8 Beats, 2 Bytes
class fixed8_2bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(fixed8_2bytes_seq)
  axi_trans tr;

  function new(string name = "fixed8_2bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "fixed8_2bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 7;
    tr.arlen   = 7;
    tr.awsize  = 1;
    tr.arsize  = 1;
    tr.awburst = 0;
    tr.arburst = 0;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "fixed8_2bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 8. FIXED 16 Beats, 2 Bytes
class fixed16_2bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(fixed16_2bytes_seq)
  axi_trans tr;

  function new(string name = "fixed16_2bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "fixed16_2bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 15;
    tr.arlen   = 15;
    tr.awsize  = 1;
    tr.arsize  = 1;
    tr.awburst = 0;
    tr.arburst = 0;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "fixed16_2bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 9. FIXED 1 Beat, 4 Bytes
class fixed1_4bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(fixed1_4bytes_seq)
  axi_trans tr;

  function new(string name = "fixed1_4bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "fixed1_4bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 0;
    tr.arlen   = 0;
    tr.awsize  = 2;
    tr.arsize  = 2;
    tr.awburst = 0;
    tr.arburst = 0;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "fixed1_4bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 10. FIXED 4 Beats, 4 Bytes
class fixed4_4bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(fixed4_4bytes_seq)
  axi_trans tr;

  function new(string name = "fixed4_4bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "fixed4_4bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 3;
    tr.arlen   = 3;
    tr.awsize  = 2;
    tr.arsize  = 2;
    tr.awburst = 0;
    tr.arburst = 0;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "fixed4_4bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 11. FIXED 8 Beats, 4 Bytes
class fixed8_4bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(fixed8_4bytes_seq)
  axi_trans tr;

  function new(string name = "fixed8_4bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "fixed8_4bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 7;
    tr.arlen   = 7;
    tr.awsize  = 2;
    tr.arsize  = 2;
    tr.awburst = 0;
    tr.arburst = 0;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "fixed8_4bytes_seq has ended", UVM_LOW)
  endtask
endclass

// 12. FIXED 16 Beats, 4 Bytes
class fixed16_4bytes_seq extends uvm_sequence#(axi_trans);
  `uvm_object_utils(fixed16_4bytes_seq)
  axi_trans tr;

  function new(string name = "fixed16_4bytes_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "fixed16_4bytes_seq has started", UVM_LOW)
    #40;
    tr = axi_trans::type_id::create("tr");
    start_item(tr);
    assert(tr.randomize());
    tr.awlen   = 15;
    tr.arlen   = 15;
    tr.awsize  = 2;
    tr.arsize  = 2;
    tr.awburst = 0;
    tr.arburst = 0;
    tr.awaddr  = 16;
    tr.araddr  = 16;
    finish_item(tr);
    `uvm_info(get_type_name(), "fixed16_4bytes_seq has ended", UVM_LOW)
  endtask
endclass


