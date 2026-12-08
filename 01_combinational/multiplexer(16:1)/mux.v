module mux(input [15:0] d,input [3:0]sel,output reg y);
always @(*) begin
y=d[sel];
end
endmodule
