module mux4(a,b,c,sel,out);

input [47:0] a,b,c;
input [1:0] sel;
output [47:0] out;
assign out = (sel==2'b00)?48'b00:(sel==2'b01)?c:(sel==2'b10)?b:a;
endmodule