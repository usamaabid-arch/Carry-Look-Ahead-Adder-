module Carry_adder_F(
input logic A0,A1,A2,A3, B0,B1,B2,B3,Cin,
 output logic C1,C2,C3,C4
    );
  
    // as we know that each bit added a delay so firstly added least bit then add 2nd least bit then higher and higher. 
    // my this design no delay required. 
    //C1=g0+p0Cin
    assign C1=(A0&B0) | ((A0^B0)&Cin);
    //C2=g1+p1g0+p1p0Cin
    assign  C2=(A1&B1)| ((A1^B1)&(A0&B0)) | ((A1^B1)&(A0^B0)&Cin);
    
    //C3=g2 + g1p2 +p2p1g0 +p2p1p0Cin
    
   assign  C3= (A2&B2)|((A2^B2)&(A1&B1))| ((A2^B2)&(A1^B1)&(A0&B0)) | ((A2^B2)&(A1^B1)&(A0^B0)&Cin);  
    
     //C4=g3   p3g2 + p3g1p2 +p3p2p1g0 +p3p2p1p0Cin
    
    assign  C4= (A3&B3) |  ( (A3^B3) &(A2&B2))  |((A3^B3)& (A2^B2)&(A1&B1))| ((A3^B3)&(A2^B2)&(A1^B1)&(A0&B0)) | ((A3^B3)&(A2^B2)&(A1^B1)&(A0^B0)&Cin);  
    
    
endmodule
