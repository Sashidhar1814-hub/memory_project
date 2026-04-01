class mem_mon;
	virtual mem_intr vif;
	mem_tx tx;
	task run();
		vif=tb.pif;
		forever begin
			tx=new();
			@( vif.mon_cb);
			if(vif.mon_cb.valid&&vif.mon_cb.ready)begin
			tx.wr_rd=vif.mon_cb.wr_rd;
			tx.addr=vif.mon_cb.addr;
			if(tx.wr_rd==1)
			tx.wdata=vif.mon_cb.wdata;
			else
			tx.wdata=0;
			if(tx.wr_rd==0)begin
				@( vif.mon_cb);
				tx.rdata=vif.mon_cb.rdata;
			end
			else
           tx.rdata=0;
		   mem_common::mon2cov.put(tx);
		   mem_common::mon2sbd.put(tx);
           tx.print("mem_mon");
		  end
		end
	endtask
endclass
