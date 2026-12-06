module full_sub(input a,b,c, output diff ,carry);

assign diff=a^b^c;
assign carry= (~a)&b + (~a)&c + b&c;
endmodule

