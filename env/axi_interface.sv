interface axi_if();
  logic        awvalid, awready;
  logic [3:0]  awid, awlen;
  logic [2:0]  awsize;
  logic [31:0] awaddr;
  logic [1:0]  awburst;
  
  logic        wvalid, wready;
  logic [3:0]  wid;
  logic [31:0] wdata;
  logic [3:0]  wstrb;
  logic        wlast;
  
  logic        bready, bvalid;
  logic [3:0]  bid;
  logic [1:0]  bresp;
  
  logic        arvalid, arready;
  logic [3:0]  arid, arlen;
  logic [2:0]  arsize;
  logic [31:0] araddr;
  logic [1:0]  arburst;
  
  logic        rvalid, rready;
  logic [3:0]  rid;
  logic [31:0] rdata;
  logic        rlast;
  logic [1:0]  rresp;
  logic        clk, resetn;
  logic [31:0] next_addrwr, next_addrrd;
endinterface