module dsp_tp();

reg [17:0] a,b,d,bcin;
reg [47:0] c, pcin;
wire [35:0] m;
wire [47:0] p, PCOUT;
wire [17:0] bcout;
reg carryin,clk,cea,ceb,cec,cecarryin,ced,cem,ceopmode,cep,RSTA,RSTB,RSTC,RSTCARRYIN ,
RSTD,RSTM,RSTOPMODE,RSTP ; 

reg [7:0] OPMODE;
wire carryout,carryoutf;


dsp DSP(a,b,c,d,carryin,m,p,carryout,carryoutf,clk,OPMODE,cea,ceb,cec,cecarryin,ced,cem,ceopmode,cep,
 RSTA,RSTB,RSTC,RSTCARRYIN ,RSTD,RSTM,RSTOPMODE,RSTP,bcout,PCOUT,pcin,bcin);

initial begin
  clk=0;
  forever begin
   #1 clk=~clk;
  end
end

initial begin
    RSTA=1;
    RSTB=1;
    RSTC=1;
    RSTCARRYIN=1;
    RSTD=1;
    RSTM=1;
    RSTOPMODE=1;
    RSTP=1;
    a=$random;
    b=$random;
    d=$random;
    bcin=$random;
    c=$random;
    pcin=$random;
    
    OPMODE=$random;
    carryin=$random;
   
    cea=$random;
    ceb=$random;
    cec=$random;
    cecarryin=$random;
    ced=$random;
    cem=$random;
    ceopmode=$random;
    cep=$random;
   
    @(negedge clk);

   if(p!=0 || m!=0 || PCOUT!=0 || bcout!=0 || carryout!=0 || carryoutf!=0) begin
   
   $display("error in reset");
   $stop;
   end


    RSTA=0;
    RSTB=0;
    RSTC=0;
    RSTCARRYIN=0;
    RSTD=0;
    RSTM=0;
    RSTOPMODE=0;
    RSTP=0;
    cea=1;
    ceb=1;
    cec=1;
    cecarryin=1;
    ced=1;
    cem=1;
    ceopmode=1;
    cep=1;
 /////////// verify for path 1////////
    
    a=18'd20;
    b=18'd10;
    d=18'd25;
    bcin=$random;
    c=48'd350;
    pcin=$random;
    OPMODE=8'b11011101;
    carryin=$random;
    repeat(4)  @(negedge clk);
     
     $display("p=%h,m=%h,pcout=%h,bcout=%h,carryout=%h,carryoutf=%h",p,m,PCOUT,bcout,carryout,carryoutf);

     if(p!=48'h32 || m!=36'h12c || PCOUT!=48'h32 || bcout!=18'hf || carryout!=0 || carryoutf!=0) begin
     $display("error");
     $stop;
     end
/////////// verify for path 2////////
    
    a=18'd20;
    b=18'd10;
    d=18'd25;
    bcin=$random;
    c=48'd350;
    pcin=$random;
    OPMODE=8'b00010000;
    carryin=$random;
   repeat(3) @(negedge clk);
   
   $display("p=%h,m=%h,pcout=%h,bcout=%h,carryout=%h,carryoutf=%h",p,m,PCOUT,bcout,carryout,carryoutf);

     if(p!=48'd0 || m!=36'h2bc || PCOUT!=48'd0 || bcout!=18'h23 || carryout!=0 || carryoutf!=0) begin
   $display("error");
   $stop;
   end
   /////////// verify for path 3////////////
    
    a=18'd20;
    b=18'd10;
    d=18'd25;
    bcin=$random;
    c=48'd350;
    pcin=$random;
    OPMODE=8'b00001010;
    carryin=$random;
    repeat(3) @(negedge clk);
    $display("p=%h,m=%h,pcout=%h,bcout=%h,carryout=%h,carryoutf=%h",p,m,PCOUT,bcout,carryout,carryoutf);

     if(p!=PCOUT || m!=36'hc8  || bcout!=18'ha || carryout!=carryoutf ) begin
       $display("error");
      $stop;
      end
   /////////// verify for path 4////////
    
    a=18'd5;
    b=18'd6;
    d=18'd25;
    bcin=$random;
    c=48'd350;
    pcin=48'd3000;
    OPMODE=8'b10100111;
    carryin=$random;
   repeat(3) @(negedge clk);
    
    $display("p=%h,m=%h,pcout=%h,bcout=%h,carryout=%h,carryoutf=%h",p,m,PCOUT,bcout,carryout,carryoutf);
     if(p!=48'hfe6fffec0bb1 || m!=36'h1e || PCOUT!=48'hfe6fffec0bb1 || bcout!=18'h6 || carryout!=1'h1 || carryoutf!=1'h1) begin
   $display("error");
     $stop;
end


$stop;
end

endmodule


//####### Youssef Mohammed Makboul Abdelhady ######//