module block1(a,out,clk,rst,e);
parameter size=18;
parameter rsttype="sync";
parameter a00_reg=0;
input rst;
input e;
input clk; 
input [size-1:0] a;
reg [size-1:0] a_reg;
output  [size-1:0] out; 
generate
    if(rsttype=="sync") begin
    always @(posedge clk) begin
    if(e) begin
    if(rst)
    a_reg<=0;
    else 
    a_reg<=a;
    end 
    end
    end
    else if (rsttype=="async") begin
    always @(posedge clk or posedge rst ) begin
    if(e) begin
    if(rst)
    a_reg<=0;
    else 
    a_reg<=a;
    end
    end
    end
endgenerate
 assign out =(a00_reg==0)?a:a_reg;

endmodule 









