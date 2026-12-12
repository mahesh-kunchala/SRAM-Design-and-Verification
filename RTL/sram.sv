module sram(
input clk,rst,wr,rd,
input [7:0]din,
input [3:0] addr,
output reg [7:0] dout);
reg [7:0]mem[0:15];
integer i;
always@(posedge clk)
begin
if(rst)
begin
dout<=8'b0;
for(i=0;i<16;i=i+1)
mem[i]<=8'b0;
end
else begin
case({wr,rd})
2'b00 : dout <= 8'b0;
2'b10 : mem[addr] <= din;
2'b01 : dout <= mem[addr];
2'b11 : dout <= 8'bx;
default : dout <= 8'b0;
endcase
end
end
endmodule
