interface mem_intr(input reg clk,res);
	bit wr_rd,valid,ready;
	bit [`ADDR_WIDTH-1:0]addr;
	bit [`WIDTH-1:0]wdata;
	bit [`WIDTH-1:0]rdata;
	clocking bfm_cb @(posedge clk);
		default input #0 output#1;
		output wr_rd,wdata,addr,valid;
		inout rdata,ready;
	endclocking
		clocking mon_cb @(posedge clk);
		default input #1;
		input wr_rd,wdata,addr,valid,rdata,ready;
	endclocking

endinterface
