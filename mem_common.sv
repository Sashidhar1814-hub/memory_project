class mem_common;
`define WIDTH 8
`define DEPTH 16
`define ADDR_WIDTH $clog2(`DEPTH)

static string test_name;
static int  N;
static mailbox gen2bfm=new();
static mailbox mon2cov=new();
static mailbox mon2sbd=new();
static int  matching;
static int  mismatching;

endclass
