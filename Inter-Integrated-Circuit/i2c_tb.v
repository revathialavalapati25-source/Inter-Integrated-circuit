`timescale 1ns/1ps

module i2c_tb;

reg clk;
reg rst;
reg start;
reg rw;

reg [6:0] address;
reg [7:0] data_in;

wire [7:0] data_out;
wire busy;
wire done;

i2c_master uut(

.clk(clk),
.rst(rst),
.start(start),
.address(address),
.rw(rw),
.data_in(data_in),
.data_out(data_out),
.busy(busy),
.done(done)

);

always #5 clk = ~clk;

initial
begin

$dumpfile("dump.vcd");
$dumpvars(0,i2c_tb);

clk=0;
rst=1;
start=0;

#20;

rst=0;

address=7'b1010000;
data_in=8'h55;

rw=0;
start=1;
#10;

start=0;
#30;

rw=1;
start=1;
#10;

start=0;

#40;

$finish;

end

endmodule