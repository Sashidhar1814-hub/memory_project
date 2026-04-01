class mem_env;
	mem_agt agt;
	mem_sbd sbd;
	task run();
		$display("mem_env is happend");
		sbd=new();
		agt=new();
		fork 
		agt.run();
		sbd.run();
		join
	endtask
endclass
