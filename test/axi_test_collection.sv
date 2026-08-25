// MASTER TEST: EXECUTES ALL 33 SEQUENCES SEQUENTIALLY
class axi_all_tests extends uvm_test;
  `uvm_component_utils(axi_all_tests)

  axi_env env;

  // --- 1. DECLARE FIXED BURST SEQUENCES (1 - 12) ---
  fixed1_1byte_seq    f1_1_b;
  fixed4_1byte_seq    f4_1_b;
  fixed8_1byte_seq    f8_1_b;
  fixed16_1byte_seq   f16_1_b;

  fixed1_2bytes_seq   f1_2_b;
  fixed4_2bytes_seq   f4_2_b;
  fixed8_2bytes_seq   f8_2_b;
  fixed16_2bytes_seq  f16_2_b;

  fixed1_4bytes_seq   f1_4_b;
  fixed4_4bytes_seq   f4_4_b;
  fixed8_4bytes_seq   f8_4_b;
  fixed16_4bytes_seq  f16_4_b;

  // --- 2. DECLARE INCR BURST SEQUENCES (13 - 24) ---
  incr1_1byte_seq     i1_1_b;
  incr4_1byte_seq     i4_1_b;
  incr8_1byte_seq     i8_1_b;
  incr16_1byte_seq    i16_1_b;

  incr1_2bytes_seq    i1_2_b;
  incr4_2bytes_seq    i4_2_b;
  incr8_2bytes_seq    i8_2_b;
  incr16_2bytes_seq   i16_2_b;

  incr1_4bytes_seq    i1_4_b;
  incr4_4bytes_seq    i4_4_b;
  incr8_4bytes_seq    i8_4_b;
  incr16_4bytes_seq   i16_4_b;

  // --- 3. DECLARE WRAP BURST SEQUENCES (25 - 33) ---
  wrap4_1byte_seq     w4_1_b;
  wrap8_1byte_seq     w8_1_b;
  wrap16_1byte_seq    w16_1_b;

  wrap4_2bytes_seq    w4_2_b;
  wrap8_2bytes_seq    w8_2_b;
  wrap16_2bytes_seq   w16_2_b;

  wrap4_4bytes_seq    w4_4_b;
  wrap8_4bytes_seq    w8_4_b;
  wrap16_4bytes_seq   w16_4_b;
  
  // --- 4. DECLARE SLVERR SEQUENCE (34) ---
  slverr_wr_rd_sequence sl_seq;

  function new(string name = "axi_all_tests", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = axi_env::type_id::create("env", this);

    // --- INSTANTIATE FIXED SEQUENCES ---
    f1_1_b   = fixed1_1byte_seq::type_id::create("f1_1_b");
    f4_1_b   = fixed4_1byte_seq::type_id::create("f4_1_b");
    f8_1_b   = fixed8_1byte_seq::type_id::create("f8_1_b");
    f16_1_b  = fixed16_1byte_seq::type_id::create("f16_1_b");

    f1_2_b   = fixed1_2bytes_seq::type_id::create("f1_2_b");
    f4_2_b   = fixed4_2bytes_seq::type_id::create("f4_2_b");
    f8_2_b   = fixed8_2bytes_seq::type_id::create("f8_2_b");
    f16_2_b  = fixed16_2bytes_seq::type_id::create("f16_2_b");

    f1_4_b   = fixed1_4bytes_seq::type_id::create("f1_4_b");
    f4_4_b   = fixed4_4bytes_seq::type_id::create("f4_4_b");
    f8_4_b   = fixed8_4bytes_seq::type_id::create("f8_4_b");
    f16_4_b  = fixed16_4bytes_seq::type_id::create("f16_4_b");

    // --- INSTANTIATE INCR SEQUENCES ---
    i1_1_b   = incr1_1byte_seq::type_id::create("i1_1_b");
    i4_1_b   = incr4_1byte_seq::type_id::create("i4_1_b");
    i8_1_b   = incr8_1byte_seq::type_id::create("i8_1_b");
    i16_1_b  = incr16_1byte_seq::type_id::create("i16_1_b");

    i1_2_b   = incr1_2bytes_seq::type_id::create("i1_2_b");
    i4_2_b   = incr4_2bytes_seq::type_id::create("i4_2_b");
    i8_2_b   = incr8_2bytes_seq::type_id::create("i8_2_b");
    i16_2_b  = incr16_2bytes_seq::type_id::create("i16_2_b");

    i1_4_b   = incr1_4bytes_seq::type_id::create("i1_4_b");
    i4_4_b   = incr4_4bytes_seq::type_id::create("i4_4_b");
    i8_4_b   = incr8_4bytes_seq::type_id::create("i8_4_b");
    i16_4_b  = incr16_4bytes_seq::type_id::create("i16_4_b");

    // --- INSTANTIATE WRAP SEQUENCES ---
    w4_1_b   = wrap4_1byte_seq::type_id::create("w4_1_b");
    w8_1_b   = wrap8_1byte_seq::type_id::create("w8_1_b");
    w16_1_b  = wrap16_1byte_seq::type_id::create("w16_1_b");

    w4_2_b   = wrap4_2bytes_seq::type_id::create("w4_2_b");
    w8_2_b   = wrap8_2bytes_seq::type_id::create("w8_2_b");
    w16_2_b  = wrap16_2bytes_seq::type_id::create("w16_2_b");

    w4_4_b   = wrap4_4bytes_seq::type_id::create("w4_4_b");
    w8_4_b   = wrap8_4bytes_seq::type_id::create("w8_4_b");
    w16_4_b  = wrap16_4bytes_seq::type_id::create("w16_4_b");
    
    // --- INSTANTIATE SLVERR SEQUENCE ---
    sl_seq   = slverr_wr_rd_sequence::type_id::create("sl_seq") ;

  endfunction

  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    phase.raise_objection(this);

    // --- EXECUTE ALL 12 FIXED SEQUENCES ---
    f1_1_b.start(env.agent.sqr);
    f4_1_b.start(env.agent.sqr);
    f8_1_b.start(env.agent.sqr);
    f16_1_b.start(env.agent.sqr);

    f1_2_b.start(env.agent.sqr);
    f4_2_b.start(env.agent.sqr);
    f8_2_b.start(env.agent.sqr);
    f16_2_b.start(env.agent.sqr);

    f1_4_b.start(env.agent.sqr);
    f4_4_b.start(env.agent.sqr);
    f8_4_b.start(env.agent.sqr);
    f16_4_b.start(env.agent.sqr);

    // --- EXECUTE ALL 12 INCR SEQUENCES ---
    i1_1_b.start(env.agent.sqr);
    i4_1_b.start(env.agent.sqr);
    i8_1_b.start(env.agent.sqr);
    i16_1_b.start(env.agent.sqr);

    i1_2_b.start(env.agent.sqr);
    i4_2_b.start(env.agent.sqr);
    i8_2_b.start(env.agent.sqr);
    i16_2_b.start(env.agent.sqr);

    i1_4_b.start(env.agent.sqr);
    i4_4_b.start(env.agent.sqr);
    i8_4_b.start(env.agent.sqr);
    i16_4_b.start(env.agent.sqr);

    // --- EXECUTE ALL 9 WRAP SEQUENCES ---
    w4_1_b.start(env.agent.sqr);
    w8_1_b.start(env.agent.sqr);
    w16_1_b.start(env.agent.sqr);

    w4_2_b.start(env.agent.sqr);
    w8_2_b.start(env.agent.sqr);
    w16_2_b.start(env.agent.sqr);

    w4_4_b.start(env.agent.sqr);
    w8_4_b.start(env.agent.sqr);
    w16_4_b.start(env.agent.sqr);

    // --- EXECUTE SLVERR SEQUENCE ---
    sl_seq.start(env.agent.sqr);
    #100;
    phase.drop_objection(this);
  endtask
endclass