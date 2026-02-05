`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Yash Satone
// 
// Create Date: 31.01.2026 10:43:02
// Design Name: mux 2:1
// Module Name: tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb;
    
    reg a ;
    reg b ;
    reg sel; 
    wire y;
    
    rtl uut (.a(a),
            .b(b),
            .sel(sel),
            .y(y)
            );

//there are two part activate them by removing forward slash.

//first part (writing all inputs manually)
    /*        
    initial begin
    $display("Testing Start");
      
    a=1;b=0; sel=0; #10;
    $display("Time=%0t,a=%b,b=%b,sel=%b,y=%0t",$time,a,b,sel,y );
    
    a=0; b=1; sel=0; #10;
    $display("Time=%0t, a=%b, b=%b, sel=%b, y=%0t",$time,a,b,sel,y);
    
    a=1; b=0; sel=1; #10;
    $display("Time=0t, a=%b, b=%b, sel%b, y=%0t",$time,a,b,sel,y);
    
    a=; b=1; sel=1; #10;
    $display("Time=%0t, a=%b, b=%b, sel=%b, y=%0t",$time,a,b,sel,y);
    
    $display("Testing Finished");
    
    $finish  ;
    end 
    */
    
//second part ( using for loop)
    integer i; 
    
    initial begin
     $display("Automated Testing Started");
     $display("sel a b | y");
    
      for(i=0;i<8;i=i+1)begin; 
      {sel, a, b} = i;
      #10;
      $display("%b %b %b | %b", sel,a,b,y);
      end
     
      $display("Testing finished");
      $finish;
     end
     
    
    
 endmodule
