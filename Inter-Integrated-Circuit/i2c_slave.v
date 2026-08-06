module i2c_slave(

input clk,
input [6:0] address,
input [7:0] data_in,

output reg ack,
output reg [7:0] data_out

);

parameter SLAVE_ADDR = 7'b1010000;

always @(posedge clk)
begin

if(address==SLAVE_ADDR)
begin
ack <= 1;
data_out <= data_in;
end

else
begin
ack <= 0;
data_out <= 8'd0;
end

end

endmodule