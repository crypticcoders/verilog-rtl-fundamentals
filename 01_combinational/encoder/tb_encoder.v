`timescale 1ns/1ps

module tb_encoder;
reg  [7:0] in;
wire [2:0] y;
wire       valid;
integer    i;

encoder uut (.in(in),.y(y),.valid(valid));
initial begin
in = 8'b00000000; #10;
for (i = 0; i < 8; i = i + 1) begin
in = 8'b1 << i;
#10;
end

in = 8'b00010101; #10; 
in = 8'b10101010; #10; 
in = 8'b01000011; #10;
end
endmodule
