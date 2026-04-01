class mem_cov;
	mem_tx tx;
	covergroup CG;
		WR_RD:coverpoint tx.wr_rd{
				bins WRITES={1'b1};
				bins READS={1'b0};
		}
		ADDR:coverpoint tx.addr{
		}

	endgroup
	function new();
		CG=new();
	endfunction
	task run();
		forever begin
			mem_common::mon2cov.get(tx);
			tx.print("mem_cov");
			CG.sample();
		end
	endtask
endclass
