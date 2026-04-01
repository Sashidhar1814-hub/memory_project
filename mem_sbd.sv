class mem_sbd;
	mem_tx tx;
	int ass[int];
	task run();
		forever begin
			mem_common::mon2sbd.get(tx);
			tx.print("mem_sbd");
			if(tx.wr_rd==1) ass[tx.addr]=tx.wdata;
			else begin 
			if(ass[tx.addr]==tx.rdata)begin
				mem_common::matching++;
			end
			else
				mem_common::mismatching++;
			end

		end
	endtask
endclass
