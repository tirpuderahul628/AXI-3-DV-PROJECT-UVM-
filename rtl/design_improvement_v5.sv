module axi_slave(
  //////////////// global control signals
  input clk,
  input resetn,
  
  ///////////////// write address channel
  input        awvalid,  /// master is sending new address  
  output reg   awready,  /// slave is ready to accept request
  input [3:0]  awid,     ////// unique ID for each transaction
  input [3:0]  awlen,    ////// burst length AXI3 : 1 to 16, AXI4 : 1 to 256
  input [2:0]  awsize,   ////unique transaction size : 1,2,4,8,16 ...128 bytes
  input [31:0] awaddr,   ////write adress of transaction
  input [1:0]  awburst,  ////burst type : fixed , INCR , WRAP
  
  /////////////////// write data channel
  input        wvalid,   //// master is sending new data
  output reg   wready,   //// slave is ready to accept new data 
  input [3:0]  wid,      /// unique id for transaction
  input [31:0] wdata,    //// data 
  input [3:0]  wstrb,    //// lane having valid data
  input        wlast,    //// last transfer in write burst
 
  /////////////// write response channel
  input        bready,   ///master is ready to accept response
  output reg   bvalid,   //// slave has valid response
  output reg [3:0] bid,  ////unique id for transaction
  output reg [1:0] bresp,/// status of write transaction 
  
  ////////////// read address channel
  output reg   arready,  //read address ready signal from slave
  input [3:0]  arid,     //read address id
  input [31:0] araddr,   //read address signal
  input [3:0]  arlen,    //length of the burst
  input [2:0]  arsize,   //number of bytes in a transfer
  input [1:0]  arburst,  //burst type - fixed, incremental, wrapping
  input        arvalid,  //address read valid signal
  
  ///////////////// read data channel
  output reg [3:0]  rid,   //read data id
  output reg [31:0] rdata, //read data from slave
  output reg [1:0]  rresp, //read response signal
  output reg        rlast, //read data last signal
  output reg        rvalid,//read data valid signal
  input             rready
);

  // FSM Typedef declarations
  typedef enum bit [1:0] {awidle = 2'b00, awstart = 2'b01, awreadys = 2'b10} awstate_type;
  typedef enum bit [2:0] {widle = 0, wstart = 1, wreadys = 2, wvalids = 3, waddr_dec = 4} wstate_type;
  typedef enum bit [1:0] {bidle = 0, bdetect_last = 1, bstart = 2, bwait = 3} bstate_type;
  typedef enum bit [1:0] {aridle = 0, arstart = 1, arreadys = 2} arstate_type;
  typedef enum bit [2:0] {ridle = 0, rstart = 1, rwait = 2, rvalids = 3, rerror = 4} rstate_type;

  awstate_type awstate, awnext_state;
  wstate_type  wstate,  wnext_state;
  bstate_type  bstate,  bnext_state;
  arstate_type arstate, arnext_state;
  rstate_type  rstate,  rnext_state;

  reg [31:0] awaddrt;
  reg [31:0] araddrt;
  reg [31:0] wdatat;
  reg [7:0]  mem[128];
  reg [31:0] retaddr;
  reg [31:0] nextaddr;
  reg        first;
  reg [7:0]  boundary;
  reg [3:0]  wlen_count;
  reg        rdfirst;
  bit [31:0] rdnextaddr, rdretaddr;
  reg [3:0]  len_count;
  reg [7:0]  rdboundary;

  ////// Synchronous sequential block (FSM & Counter updates)
  always_ff @(posedge clk or negedge resetn) begin
    if (!resetn) begin
      awstate    <= awidle;
      wstate     <= widle;
      bstate     <= bidle;
      arstate    <= aridle;
      rstate     <= ridle;
      wlen_count <= 0;
      len_count  <= 0;
      first      <= 0;
      rdfirst    <= 0;
      nextaddr   <= 0;
      rdnextaddr <= 0;
      awaddrt    <= 0;
      araddrt    <= 0;
    end else begin
      awstate <= awnext_state;
      wstate  <= wnext_state;
      bstate  <= bnext_state;
      arstate <= arnext_state;
      rstate  <= rnext_state;

      // Latch write address
      if (awvalid && (awstate == awstart))
        awaddrt <= awaddr;

      // Latch read address
      if (arvalid && (arstate == arstart))
        araddrt <= araddr;

      // Write address & counter progression
      if (wstate == widle) begin
        wlen_count <= 0;
        first      <= 0;
      end else if (wstate == waddr_dec) begin
        if (!first) begin
          nextaddr <= awaddrt;
          first    <= 1'b1;
        end else begin
          nextaddr <= retaddr;
        end
      end else if (wstate == wvalids) begin
        wlen_count <= wlen_count + 1;
      end

      // Read address & counter progression
      if (rstate == ridle) begin
        len_count <= 0;
        rdfirst   <= 0;
      end else if (rstate == rstart) begin
        if (!rdfirst) begin
          rdnextaddr <= araddrt;
          rdfirst    <= 1'b1;
        end else begin
          rdnextaddr <= rdretaddr;
        end
      end else if (rstate == rvalids) begin
        len_count <= len_count + 1;
      end
    end
  end

  ///////////// Write Address FSM
  always_comb begin
    case (awstate)
      awidle: begin
        awready      = 1'b0;
        awnext_state = awstart;
      end
      awstart: begin
        awready = 1'b0;
        if (awvalid)
          awnext_state = awreadys;
        else
          awnext_state = awstart;
      end
      awreadys: begin
        awready = 1'b1;
        if (wstate == wreadys)
          awnext_state = awidle;
        else
          awnext_state = awreadys;
      end
      default: begin
        awready      = 1'b0;
        awnext_state = awidle;
      end
    endcase
  end

  /////////////////////////// FIXED write function
  function bit [31:0] data_wr_fixed(input [3:0] wstrb, input [31:0] awaddrt);
    case (wstrb)
      4'b0001: mem[awaddrt] = wdatat[7:0];
      4'b0010: mem[awaddrt] = wdatat[15:8];
      4'b0011: begin mem[awaddrt] = wdatat[7:0]; mem[awaddrt + 1] = wdatat[15:8]; end
      4'b0100: mem[awaddrt] = wdatat[23:16];
      4'b0101: begin mem[awaddrt] = wdatat[7:0]; mem[awaddrt + 1] = wdatat[23:16]; end
      4'b0110: begin mem[awaddrt] = wdatat[15:8]; mem[awaddrt + 1] = wdatat[23:16]; end
      4'b0111: begin mem[awaddrt] = wdatat[7:0]; mem[awaddrt + 1] = wdatat[15:8]; mem[awaddrt + 2] = wdatat[23:16]; end
      4'b1000: mem[awaddrt] = wdatat[31:24];
      4'b1001: begin mem[awaddrt] = wdatat[7:0]; mem[awaddrt + 1] = wdatat[31:24]; end
      4'b1010: begin mem[awaddrt] = wdatat[15:8]; mem[awaddrt + 1] = wdatat[31:24]; end
      4'b1011: begin mem[awaddrt] = wdatat[7:0]; mem[awaddrt + 1] = wdatat[15:8]; mem[awaddrt + 2] = wdatat[31:24]; end
      4'b1100: begin mem[awaddrt] = wdatat[23:16]; mem[awaddrt + 1] = wdatat[31:24]; end
      4'b1101: begin mem[awaddrt] = wdatat[7:0]; mem[awaddrt + 1] = wdatat[23:16]; mem[awaddrt + 2] = wdatat[31:24]; end
      4'b1110: begin mem[awaddrt] = wdatat[15:8]; mem[awaddrt + 1] = wdatat[23:16]; mem[awaddrt + 2] = wdatat[31:24]; end
      4'b1111: begin mem[awaddrt] = wdatat[7:0]; mem[awaddrt + 1] = wdatat[15:8]; mem[awaddrt + 2] = wdatat[23:16]; mem[awaddrt + 3] = wdatat[31:24]; end
      default: ;
    endcase
    return awaddrt;
  endfunction

  /////////////////////////// INCR write function
  function bit [31:0] data_wr_incr(input [3:0] wstrb, input [31:0] awaddrt);
    bit [31:0] addr;
    case (wstrb)
      4'b0001: begin mem[awaddrt] = wdatat[7:0]; addr = awaddrt + 1; end
      4'b0010: begin mem[awaddrt] = wdatat[15:8]; addr = awaddrt + 1; end
      4'b0011: begin mem[awaddrt] = wdatat[7:0]; mem[awaddrt + 1] = wdatat[15:8]; addr = awaddrt + 2; end
      4'b0100: begin mem[awaddrt] = wdatat[23:16]; addr = awaddrt + 1; end
      4'b0101: begin mem[awaddrt] = wdatat[7:0]; mem[awaddrt + 1] = wdatat[23:16]; addr = awaddrt + 2; end
      4'b0110: begin mem[awaddrt] = wdatat[15:8]; mem[awaddrt + 1] = wdatat[23:16]; addr = awaddrt + 2; end
      4'b0111: begin mem[awaddrt] = wdatat[7:0]; mem[awaddrt + 1] = wdatat[15:8]; mem[awaddrt + 2] = wdatat[23:16]; addr = awaddrt + 3; end
      4'b1000: begin mem[awaddrt] = wdatat[31:24]; addr = awaddrt + 1; end
      4'b1001: begin mem[awaddrt] = wdatat[7:0]; mem[awaddrt + 1] = wdatat[31:24]; addr = awaddrt + 2; end
      4'b1010: begin mem[awaddrt] = wdatat[15:8]; mem[awaddrt + 1] = wdatat[31:24]; addr = awaddrt + 2; end
      4'b1011: begin mem[awaddrt] = wdatat[7:0]; mem[awaddrt + 1] = wdatat[15:8]; mem[awaddrt + 2] = wdatat[31:24]; addr = awaddrt + 3; end
      4'b1100: begin mem[awaddrt] = wdatat[23:16]; mem[awaddrt + 1] = wdatat[31:24]; addr = awaddrt + 2; end
      4'b1101: begin mem[awaddrt] = wdatat[7:0]; mem[awaddrt + 1] = wdatat[23:16]; mem[awaddrt + 2] = wdatat[31:24]; addr = awaddrt + 3; end
      4'b1110: begin mem[awaddrt] = wdatat[15:8]; mem[awaddrt + 1] = wdatat[23:16]; mem[awaddrt + 2] = wdatat[31:24]; addr = awaddrt + 3; end
      4'b1111: begin mem[awaddrt] = wdatat[7:0]; mem[awaddrt + 1] = wdatat[15:8]; mem[awaddrt + 2] = wdatat[23:16]; mem[awaddrt + 3] = wdatat[31:24]; addr = awaddrt + 4; end
      default: addr = awaddrt;
    endcase
    return addr;
  endfunction

  /////////////////////// Wrap Boundary Calculation
  function bit [7:0] wrap_boundary(input bit [3:0] awlen, input bit [2:0] awsize);
    bit [7:0] boundary_val;
    case (awlen)
      4'b0001: case (awsize) 3'b000: boundary_val = 2 * 1; 3'b001: boundary_val = 2 * 2; 3'b010: boundary_val = 2 * 4; default: boundary_val = 8; endcase
      4'b0011: case (awsize) 3'b000: boundary_val = 4 * 1; 3'b001: boundary_val = 4 * 2; 3'b010: boundary_val = 4 * 4; default: boundary_val = 16; endcase
      4'b0111: case (awsize) 3'b000: boundary_val = 8 * 1; 3'b001: boundary_val = 8 * 2; 3'b010: boundary_val = 8 * 4; default: boundary_val = 32; endcase
      4'b1111: case (awsize) 3'b000: boundary_val = 16 * 1; 3'b001: boundary_val = 16 * 2; 3'b010: boundary_val = 16 * 4; default: boundary_val = 64; endcase
      default: boundary_val = 64;
    endcase
    return boundary_val;
  endfunction

  /////////////////////// WRAP write function
  function bit [31:0] data_wr_wrap(input [3:0] wstrb, input [31:0] awaddrt, input [7:0] wboundary);
    bit [31:0] addr1, addr2, addr3, addr4;
    case (wstrb)
      4'b0001: begin
        mem[awaddrt] = wdatat[7:0];
        addr1 = ((awaddrt + 1) % wboundary == 0) ? (awaddrt + 1) - wboundary : awaddrt + 1;
        return addr1;
      end
      4'b0010: begin
        mem[awaddrt] = wdatat[15:8];
        addr1 = ((awaddrt + 1) % wboundary == 0) ? (awaddrt + 1) - wboundary : awaddrt + 1;
        return addr1;
      end
      4'b0011: begin
        mem[awaddrt] = wdatat[7:0];
        addr1 = ((awaddrt + 1) % wboundary == 0) ? (awaddrt + 1) - wboundary : awaddrt + 1;
        mem[addr1] = wdatat[15:8];
        addr2 = ((addr1 + 1) % wboundary == 0) ? (addr1 + 1) - wboundary : addr1 + 1;
        return addr2;
      end
      4'b0100: begin
        mem[awaddrt] = wdatat[23:16];
        addr1 = ((awaddrt + 1) % wboundary == 0) ? (awaddrt + 1) - wboundary : awaddrt + 1;
        return addr1;
      end
      4'b0101: begin
        mem[awaddrt] = wdatat[7:0];
        addr1 = ((awaddrt + 1) % wboundary == 0) ? (awaddrt + 1) - wboundary : awaddrt + 1;
        mem[addr1] = wdatat[23:16];
        addr2 = ((addr1 + 1) % wboundary == 0) ? (addr1 + 1) - wboundary : addr1 + 1;
        return addr2;
      end
      4'b0110: begin
        mem[awaddrt] = wdatat[15:8];
        addr1 = ((awaddrt + 1) % wboundary == 0) ? (awaddrt + 1) - wboundary : awaddrt + 1;
        mem[addr1] = wdatat[23:16];
        addr2 = ((addr1 + 1) % wboundary == 0) ? (addr1 + 1) - wboundary : addr1 + 1;
        return addr2;
      end
      4'b0111: begin
        mem[awaddrt] = wdatat[7:0];
        addr1 = ((awaddrt + 1) % wboundary == 0) ? (awaddrt + 1) - wboundary : awaddrt + 1;
        mem[addr1] = wdatat[15:8];
        addr2 = ((addr1 + 1) % wboundary == 0) ? (addr1 + 1) - wboundary : addr1 + 1;
        mem[addr2] = wdatat[23:16];
        addr3 = ((addr2 + 1) % wboundary == 0) ? (addr2 + 1) - wboundary : addr2 + 1;
        return addr3;
      end
      4'b1000: begin
        mem[awaddrt] = wdatat[31:24];
        addr1 = ((awaddrt + 1) % wboundary == 0) ? (awaddrt + 1) - wboundary : awaddrt + 1;
        return addr1;
      end
      4'b1001: begin
        mem[awaddrt] = wdatat[7:0];
        addr1 = ((awaddrt + 1) % wboundary == 0) ? (awaddrt + 1) - wboundary : awaddrt + 1;
        mem[addr1] = wdatat[31:24];
        addr2 = ((addr1 + 1) % wboundary == 0) ? (addr1 + 1) - wboundary : addr1 + 1;
        return addr2;
      end
      4'b1010: begin
        mem[awaddrt] = wdatat[15:8];
        addr1 = ((awaddrt + 1) % wboundary == 0) ? (awaddrt + 1) - wboundary : awaddrt + 1;
        mem[addr1] = wdatat[31:24];
        addr2 = ((addr1 + 1) % wboundary == 0) ? (addr1 + 1) - wboundary : addr1 + 1;
        return addr2;
      end
      4'b1011: begin
        mem[awaddrt] = wdatat[7:0];
        addr1 = ((awaddrt + 1) % wboundary == 0) ? (awaddrt + 1) - wboundary : awaddrt + 1;
        mem[addr1] = wdatat[15:8];
        addr2 = ((addr1 + 1) % wboundary == 0) ? (addr1 + 1) - wboundary : addr1 + 1;
        mem[addr2] = wdatat[31:24];
        addr3 = ((addr2 + 1) % wboundary == 0) ? (addr2 + 1) - wboundary : addr2 + 1;
        return addr3;
      end
      4'b1100: begin
        mem[awaddrt] = wdatat[23:16];
        addr1 = ((awaddrt + 1) % wboundary == 0) ? (awaddrt + 1) - wboundary : awaddrt + 1;
        mem[addr1] = wdatat[31:24];
        addr2 = ((addr1 + 1) % wboundary == 0) ? (addr1 + 1) - wboundary : addr1 + 1;
        return addr2;
      end
      4'b1101: begin
        mem[awaddrt] = wdatat[7:0];
        addr1 = ((awaddrt + 1) % wboundary == 0) ? (awaddrt + 1) - wboundary : awaddrt + 1;
        mem[addr1] = wdatat[23:16];
        addr2 = ((addr1 + 1) % wboundary == 0) ? (addr1 + 1) - wboundary : addr1 + 1;
        mem[addr2] = wdatat[31:24];
        addr3 = ((addr2 + 1) % wboundary == 0) ? (addr2 + 1) - wboundary : addr2 + 1;
        return addr3;
      end
      4'b1110: begin
        mem[awaddrt] = wdatat[15:8];
        addr1 = ((awaddrt + 1) % wboundary == 0) ? (awaddrt + 1) - wboundary : awaddrt + 1;
        mem[addr1] = wdatat[23:16];
        addr2 = ((addr1 + 1) % wboundary == 0) ? (addr1 + 1) - wboundary : addr1 + 1;
        mem[addr2] = wdatat[31:24];
        addr3 = ((addr2 + 1) % wboundary == 0) ? (addr2 + 1) - wboundary : addr2 + 1;
        return addr3;
      end
      4'b1111: begin
        mem[awaddrt] = wdatat[7:0];
        addr1 = ((awaddrt + 1) % wboundary == 0) ? (awaddrt + 1) - wboundary : awaddrt + 1;
        mem[addr1] = wdatat[15:8];
        addr2 = ((addr1 + 1) % wboundary == 0) ? (addr1 + 1) - wboundary : addr1 + 1;
        mem[addr2] = wdatat[23:16];
        addr3 = ((addr2 + 1) % wboundary == 0) ? (addr2 + 1) - wboundary : addr2 + 1;
        mem[addr3] = wdatat[31:24];
        addr4 = ((addr3 + 1) % wboundary == 0) ? (addr3 + 1) - wboundary : addr3 + 1;
        return addr4;
      end
      default: return awaddrt;
    endcase
  endfunction

  //////////////////// Write Data FSM
  always_comb begin
    case (wstate)
      widle: begin
        wready      = 1'b0;
        wnext_state = wstart;
        wdatat      = 0;
        retaddr     = 0;
        boundary    = 0;
      end
      wstart: begin
        wready = 1'b0;
        if (wvalid) begin
          wnext_state = waddr_dec;
          wdatat      = wdata;
        end else begin
          wnext_state = wstart;
          wdatat      = 0;
        end
        retaddr  = 0;
        boundary = 0;
      end
      waddr_dec: begin
        wready      = 1'b0;
        wdatat      = wdata;
        wnext_state = wreadys;
        retaddr     = 0;
        boundary    = 0;
      end
      wreadys: begin
        wready = 1'b1;
        wdatat = wdata;
        if (wlast == 1'b1)
          wnext_state = widle;
        else if (wlen_count < (awlen + 1))
          wnext_state = wvalids;
        else
          wnext_state = wreadys;

        case (awburst)
          2'b00: begin
            retaddr  = data_wr_fixed(wstrb, awaddrt);
            boundary = 0;
          end
          2'b01: begin
            retaddr  = data_wr_incr(wstrb, nextaddr);
            boundary = 0;
          end
          2'b10: begin
            boundary = wrap_boundary(awlen, awsize);
            retaddr  = data_wr_wrap(wstrb, nextaddr, boundary);
          end
          default: begin
            retaddr  = nextaddr;
            boundary = 0;
          end
        endcase
      end
      wvalids: begin
        wready      = 1'b0;
        wdatat      = 0;
        retaddr     = 0;
        boundary    = 0;
        wnext_state = wstart;
      end
      default: begin
        wready      = 1'b0;
        wdatat      = 0;
        retaddr     = 0;
        boundary    = 0;
        wnext_state = widle;
      end
    endcase
  end

  //////////////////////// Write Response FSM
  always_comb begin
    case (bstate)
      bidle: begin
        bid         = 4'b0;
        bresp       = 2'b0;
        bvalid      = 1'b0;
        bnext_state = bdetect_last;
      end
      bdetect_last: begin
        bid    = 4'b0;
        bresp  = 2'b0;
        bvalid = 1'b0;
        if (wlast && wvalid && wready)
          bnext_state = bstart;
        else
          bnext_state = bdetect_last;
      end
      bstart: begin
        bid    = awid;
        bvalid = 1'b1;
        if ((awaddrt < 128) && (awsize <= 3'b010))
          bresp = 2'b00;
        else if (awsize > 3'b010)
          bresp = 2'b10;
        else
          bresp = 2'b11;
        bnext_state = bwait;
      end
      bwait: begin
        bid    = awid;
        bvalid = 1'b1;
        if ((awaddrt < 128) && (awsize <= 3'b010))
          bresp = 2'b00;
        else if (awsize > 3'b010)
          bresp = 2'b10;
        else
          bresp = 2'b11;

        if (bready == 1'b1)
          bnext_state = bidle;
        else
          bnext_state = bwait;
      end
      default: begin
        bid         = 4'b0;
        bresp       = 2'b0;
        bvalid      = 1'b0;
        bnext_state = bidle;
      end
    endcase
  end

  //////////////////////// Read Address FSM
  always_comb begin
    case (arstate)
      aridle: begin
        arready      = 1'b0;
        arnext_state = arstart;
      end
      arstart: begin
        if (arvalid == 1'b1) begin
          arnext_state = arreadys;
        end else begin
          arnext_state = arstart;
        end
        arready = 1'b0;
      end
      arreadys: begin
        arnext_state = aridle;
        arready      = 1'b1;
      end
      default: begin
        arready      = 1'b0;
        arnext_state = aridle;
      end
    endcase
  end

  /////////////////////////// FIXED read function
  function void read_data_fixed(input [31:0] addr, input [2:0] arsize);
    case (arsize)
      3'b000: rdata[7:0] = mem[addr];
      3'b001: begin rdata[7:0] = mem[addr]; rdata[15:8] = mem[addr + 1]; end
      3'b010: begin
        rdata[7:0]   = mem[addr];
        rdata[15:8]  = mem[addr + 1];
        rdata[23:16] = mem[addr + 2];
        rdata[31:24] = mem[addr + 3];
      end
      default: ;
    endcase
  endfunction

  //////////////////////////// INCR read function
  function bit [31:0] read_data_incr(input [31:0] addr, input [2:0] arsize);
    bit [31:0] next_a;
    case (arsize)
      3'b000: begin rdata[7:0] = mem[addr]; next_a = addr + 1; end
      3'b001: begin rdata[7:0] = mem[addr]; rdata[15:8] = mem[addr + 1]; next_a = addr + 2; end
      3'b010: begin
        rdata[7:0]   = mem[addr];
        rdata[15:8]  = mem[addr + 1];
        rdata[23:16] = mem[addr + 2];
        rdata[31:24] = mem[addr + 3];
        next_a       = addr + 4;
      end
      default: next_a = addr;
    endcase
    return next_a;
  endfunction

  //////////////////////////// WRAP read function
  function bit [31:0] read_data_wrap(input bit [31:0] addr, input bit [2:0] rsize, input [7:0] rboundary);
    bit [31:0] addr1, addr2, addr3, addr4;
    case (rsize)
      3'b000: begin
        rdata[7:0] = mem[addr];
        addr1 = (((addr + 1) % rboundary) == 0) ? (addr + 1) - rboundary : (addr + 1);
        return addr1;
      end
      3'b001: begin
        rdata[7:0] = mem[addr];
        addr1 = (((addr + 1) % rboundary) == 0) ? (addr + 1) - rboundary : (addr + 1);
        rdata[15:8] = mem[addr1];
        addr2 = (((addr1 + 1) % rboundary) == 0) ? (addr1 + 1) - rboundary : (addr1 + 1);
        return addr2;
      end
      3'b010: begin
        rdata[7:0] = mem[addr];
        addr1 = (((addr + 1) % rboundary) == 0) ? (addr + 1) - rboundary : (addr + 1);
        rdata[15:8] = mem[addr1];
        addr2 = (((addr1 + 1) % rboundary) == 0) ? (addr1 + 1) - rboundary : (addr1 + 1);
        rdata[23:16] = mem[addr2];
        addr3 = (((addr2 + 1) % rboundary) == 0) ? (addr2 + 1) - rboundary : (addr2 + 1);
        rdata[31:24] = mem[addr3];
        addr4 = (((addr3 + 1) % rboundary) == 0) ? (addr3 + 1) - rboundary : (addr3 + 1);
        return addr4;
      end
      default: return addr;
    endcase
  endfunction

  ///////////////////////////////// Read Data FSM
  always_comb begin
    case (rstate)
      ridle: begin
        rid         = 0;
        rdata       = 0;
        rresp       = 0;
        rlast       = 0;
        rvalid      = 0;
        rdretaddr   = 0;
        rdboundary  = 0;
        if (arvalid || (arstate == arreadys))
          rnext_state = rstart;
        else
          rnext_state = ridle;
      end

      rstart: begin
        rid   = arid;
        rdata = 0;
        if ((araddrt < 128) && (arsize <= 3'b010)) begin
          rvalid      = 1'b1;
          rlast       = (len_count == arlen);
          rnext_state = rwait;
          rresp       = 2'b00;
          case (arburst)
            2'b00: begin
              rdboundary = 0;
              read_data_fixed(araddrt, arsize);
              rdretaddr  = araddrt;
            end
            2'b01: begin
              rdboundary = 0;
              rdretaddr  = read_data_incr(rdnextaddr, arsize);
            end
            2'b10: begin
              rdboundary = wrap_boundary(arlen, arsize);
              rdretaddr  = read_data_wrap(rdnextaddr, arsize, rdboundary);
            end
            default: begin
              rdboundary = 0;
              rdretaddr  = rdnextaddr;
            end
          endcase
        end else if ((araddrt >= 128) && (arsize <= 3'b010)) begin
          rresp       = 2'b11;
          rvalid      = 1'b1;
          rlast       = 1'b1;
          rdboundary  = 0;
          rdretaddr   = 0;
          rnext_state = rerror;
        end else if (arsize > 3'b010) begin
          rresp       = 2'b10;
          rvalid      = 1'b1;
          rlast       = 1'b1;
          rdboundary  = 0;
          rdretaddr   = 0;
          rnext_state = rerror;
        end else begin
          rresp       = 0;
          rvalid      = 0;
          rlast       = 0;
          rdboundary  = 0;
          rdretaddr   = 0;
          rnext_state = ridle;
        end
      end

      rwait: begin
        rid   = arid;
        rdata = 0;
        if ((araddrt < 128) && (arsize <= 3'b010)) begin
          rvalid = 1'b1;
          rlast  = (len_count == arlen);
          rresp  = 2'b00;
          case (arburst)
            2'b00: begin
              rdboundary = 0;
              read_data_fixed(araddrt, arsize);
              rdretaddr  = araddrt;
            end
            2'b01: begin
              rdboundary = 0;
              rdretaddr  = read_data_incr(rdnextaddr, arsize);
            end
            2'b10: begin
              rdboundary = wrap_boundary(arlen, arsize);
              rdretaddr  = read_data_wrap(rdnextaddr, arsize, rdboundary);
            end
            default: begin
              rdboundary = 0;
              rdretaddr  = rdnextaddr;
            end
          endcase
        end else begin
          rvalid     = 1'b1;
          rlast      = 1'b1;
          rresp      = 2'b10;
          rdboundary = 0;
          rdretaddr  = 0;
        end

        if (rready == 1'b1)
          rnext_state = rvalids;
        else
          rnext_state = rwait;
      end

      rvalids: begin
        rid         = 0;
        rdata       = 0;
        rresp       = 0;
        rvalid      = 1'b0;
        rlast       = 1'b0;
        rdboundary  = 0;
        rdretaddr   = 0;
        if (len_count == arlen)
          rnext_state = ridle;
        else
          rnext_state = rstart;
      end

      rerror: begin
        rid        = 0;
        rdata      = 0;
        rresp      = 0;
        rvalid     = 1'b0;
        rdboundary = 0;
        rdretaddr  = 0;
        if (len_count < arlen) begin
          if (arready)
            rnext_state = rstart;
          else
            rnext_state = rerror;
          rlast = 1'b0;
        end else begin
          rlast       = 1'b1;
          rnext_state = ridle;
        end
      end

      default: begin
        rid         = 0;
        rdata       = 0;
        rresp       = 0;
        rlast       = 0;
        rvalid      = 0;
        rdretaddr   = 0;
        rdboundary  = 0;
        rnext_state = ridle;
      end
    endcase
  end
endmodule

//////////////////////////////////////////////
interface axi_if();
  // write address channel (aw)
  logic        awvalid;
  logic        awready;
  logic [3:0]  awid;
  logic [3:0]  awlen;
  logic [2:0]  awsize;
  logic [31:0] awaddr;
  logic [1:0]  awburst;
  
  // write data channel (w)
  logic        wvalid;
  logic        wready;
  logic [3:0]  wid;
  logic [31:0] wdata;
  logic [3:0]  wstrb;
  logic        wlast;
  
  // write response channel (b) 
  logic        bready;
  logic        bvalid;
  logic [3:0]  bid;
  logic [1:0]  bresp;
  
  // read address channel (ar)
  logic        arvalid;
  logic        arready;
  logic [3:0]  arid;
  logic [3:0]  arlen;
  logic [2:0]  arsize;
  logic [31:0] araddr;
  logic [1:0]  arburst;
  
  // read data channel (r)
  logic        rvalid;
  logic        rready;
  logic [3:0]  rid;
  logic [31:0] rdata;
  logic [3:0]  rstrb;
  logic        rlast;
  logic [1:0]  rresp;
  
  // global
  logic        clk;
  logic        resetn;
  
  // probe connections
  logic [31:0] next_addrwr;
  logic [31:0] next_addrrd;
endinterface