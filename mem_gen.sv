class mem_gen;
	mem_tx tx,txt,tempQ[$];
	task run();
	case(mem_common::test_name)
	"1wr":begin
		tx=new();
	    tx.randomize() with {wr_rd==1;};
		mem_common::gen2bfm.put(tx);
	    tx.print("mem_gen");
	
	end
		"5wr":begin
		tx=new();
		repeat(5)begin
	    tx.randomize() with {wr_rd==1;};
		mem_common::gen2bfm.put(tx);
	    tx.print("mem_gen");
		end
	
	end
	"1wr_1rd":begin
		tx=new();
	    tx.randomize() with {wr_rd==1;};
	    tx.print("mem_gen");
	
		txt=tx;
			mem_common::gen2bfm.put(txt);
		tx=new();
	    tx.randomize() with {wr_rd==0;txt.addr==tx.addr;tx.wdata==0;};
		mem_common::gen2bfm.put(tx);
	    tx.print("mem_gen");

		end
		"5wr_5rd":begin
		tx=new();
		repeat(5) begin
	    tx.randomize() with {wr_rd==1;};
	    tx.print("mem_gen");
		txt=new tx;
		tempQ.push_back(txt);
		mem_common::gen2bfm.put(txt);
		end
		repeat(5)begin
		txt=tempQ.pop_front();	
		tx=new();
		    tx.randomize() with {wr_rd==0;txt.addr==tx.addr;tx.wdata==0;};
		mem_common::gen2bfm.put(tx);
	    tx.print("mem_gen");
		end
		end
		"Nwr_Nrd":begin
		tx=new();
		repeat(mem_common::N) begin
	    tx.randomize() with {wr_rd==1;};
	    tx.print("mem_gen");
		txt=new tx;
		tempQ.push_back(txt);
		mem_common::gen2bfm.put(txt);
		end
		repeat(mem_common::N)begin
		txt=tempQ.pop_front();	
		tx=new();
		    tx.randomize() with {wr_rd==0;txt.addr==tx.addr;tx.wdata==0;};
	    tx.print("mem_gen");
		end
      end
	endcase

	endtask
endclass
