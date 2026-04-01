class mem_agt;
	mem_gen gen;
	mem_cov cov;
	mem_bfm bfm;
	mem_mon mon;
	task run();
		$display("mem_agt is happend");
		gen=new();
		bfm=new();
		mon=new();
		cov=new();
		fork
		gen.run();
		bfm.run();
		mon.run();
		cov.run();

		join
	endtask
endclass
