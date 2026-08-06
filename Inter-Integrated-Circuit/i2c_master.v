module i2c_master(
    input clk,
    input rst,
    input start,
    input [6:0] address,
    input rw,
    input [7:0] data_in,
    output reg [7:0] data_out,
    output reg busy,
    output reg done
);

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        busy <= 0;
        done <= 0;
        data_out <= 8'd0;
    end
    else if(start)
    begin
        busy <= 1;

        if(rw==0)
            data_out <= data_in;
        else
            data_out <= 8'hA5;

        busy <= 0;
        done <= 1;
    end
    else
        done <= 0;

end

endmodule