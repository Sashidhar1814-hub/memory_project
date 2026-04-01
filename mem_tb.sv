module tb;
	reg clk,res;
	mem_env env;
	mem_intr pif(clk,res);
	mem dut(.clk(pif.clk),.res(pif.res),.wr_rd(pif.wr_rd),.addr(pif.addr),.wdata(pif.wdata),.rdata(pif.rdata),.valid(pif.valid),.ready(pif.ready));

	always #5 clk=~clk;
	initial begin
		$value$plusargs("test_name=%0s",mem_common::test_name);
		$value$plusargs("N=%d",mem_common::N);
	end
	initial begin
		
		clk=0;
		res=1;
		repeat(2) @(posedge clk);
		res=0;
		env=new();
		env.run();
	end
	initial begin
	#800;
	if(mem_common::matching!=0&&mem_common::mismatching==0)begin
	$display("test_passed");
	$display("matching=%0d,mismatching=%0d",mem_common::matching,mem_common::mismatching);
	end
	else begin
	$display("test_failed");
	$display("matching=%0d,mismatching=%0d",mem_common::matching,mem_common::mismatching);

end
	$finish;
	end
endmodule
