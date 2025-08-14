 module dsp(a,b,c,d,carryin,m,p,carryout,carryoutf,clk,OPMODE,cea,ceb,cec,cecarryin,ced,cem,ceopmode,cep,
 RSTA,RSTB,RSTC,RSTCARRYIN ,RSTD,RSTM,RSTOPMODE,RSTP,bcout,PCOUT,pcin,bcin);
input [17:0] a;
input [17:0] b;
input [17:0] d;
input [17:0] bcin;
input [47:0] c;
input [47:0] pcin;
output  [35:0] m;
output [47:0] p;
output [47:0] PCOUT; 
output [17:0] bcout;
input carryin,clk,cea,ceb,cec,cecarryin,ced,cem,ceopmode,cep,RSTA,RSTB,RSTC,RSTCARRYIN ,
RSTD,RSTM,RSTOPMODE,RSTP ; 
wire cin;
input [7:0] OPMODE;
output carryout,carryoutf;
parameter A0REG=0, A1REG=1,B0REG=0,B1REG=1,CREG=1, DREG=1, MREG=1,
PREG=1, CARRYINREG=1, CARRYOUTREG=1,OPMODEREG=1 ,CARRYINSEL="opmode5",B_INPUT="direct",RSTTYPE="sync";
wire [7:0] opmode;
wire [17:0] d0_reg,a0_reg,a1_reg,b_reg0,b_reg1,b_reg2;
wire [17:0] b_reg;
reg [17:0] add_sub1;
wire [47:0] c_reg,mux4_1,mux4_2;
reg [47:0] add_sub2;
wire [35:0] m0_reg,m1_reg;
wire CIN;
reg carryout_reg;

block1 #(.size(8),.rsttype(RSTTYPE),.a00_reg(OPMODEREG)) opmode_1(OPMODE,opmode,clk,RSTOPMODE,ceopmode);
block1 #(.rsttype(RSTTYPE),.a00_reg(DREG)) d_reg1 (d,d0_reg,clk,RSTD,ced);
block1 #(.rsttype(RSTTYPE),.a00_reg(A0REG)) a_reg0(a,a0_reg,clk,RSTA,cea);
block1 #(.rsttype(RSTTYPE),.a00_reg(A1REG)) a_reg1(a0_reg,a1_reg,clk,RSTA,cea);
block1 #(.size(48),.rsttype(RSTTYPE),.a00_reg(CREG)) c_reg1(c,c_reg,clk,RSTC,cec);
assign b_reg=(B_INPUT=="direct")?b:(B_INPUT=="cascade")?bcin:0;
 
block1 #(.rsttype(RSTTYPE),.a00_reg(B0REG)) b0_reg(b_reg,b_reg0,clk,RSTB,ceb);
always @(*) begin
  if(opmode[6]==0)
  add_sub1=b_reg0+d0_reg;
  else
  add_sub1=d0_reg-b_reg0;
end

assign b_reg1=(opmode[4]==0)?b_reg0:add_sub1;
block1 #(.rsttype(RSTTYPE),.a00_reg(B1REG)) b1_reg(b_reg1,b_reg2,clk,RSTB,ceb);

assign m0_reg = (a1_reg*b_reg2);
block1 #(.size(36),.rsttype(RSTTYPE),.a00_reg(MREG)) m_reg(m0_reg,m1_reg,clk,RSTM,cem);
assign bcout = b_reg2;
 assign m=m1_reg;

mux4 mux_2 ({d0_reg[11:0],a1_reg,b_reg1},p,{12'd0,m1_reg},opmode[1:0],mux4_1);
mux4 mux_3 (c_reg,p,pcin,opmode[3:2],mux4_2);

assign cin= (CARRYINSEL=="opmode5")?opmode[5]:(CARRYINSEL=="carryin")?carryin:0;



block1 #(.size(1),.rsttype(RSTTYPE),.a00_reg(CARRYINREG)) carry_reg (cin,CIN,clk,RSTCARRYIN,cecarryin);
always @(*) begin
  if(opmode[7]==0)
  {carryout_reg,add_sub2}=mux4_1+mux4_2+CIN;
  else
  {carryout_reg,add_sub2}=mux4_2-(mux4_1+CIN);
end
block1 #(.size(1),.rsttype(RSTTYPE),.a00_reg(CARRYOUTREG)) carryout_regg (carryout_reg,carryout,clk,RSTCARRYIN,cecarryin);
assign carryoutf = carryout;
block1 #(.size(48),.rsttype(RSTTYPE),.a00_reg(PREG)) p_regg (add_sub2,p,clk,RSTP,cep);
assign PCOUT = p;

endmodule 








//****a7la t7ea le akhoya makboul :)****// 