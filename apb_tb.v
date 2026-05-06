`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.09.2024 13:40:26
// Design Name: 
// Module Name: apb_tb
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


module apb_tb;
reg pclk;
reg presetn,write;
reg sel;
wire transfer;
reg [7:0] wdata;
reg [3:0] addr;

wire [7:0] prdata;
wire pwrite,psel,penable;
wire [7:0]pwdata;
wire [3:0] paddr;
wire pready;

// instantiation
apbmaster dut1(.pclk(pclk),.write(write),.presetn(presetn),.sel(sel),.transfer(transfer),.wdata(wdata),.addr(addr),.pwrite(pwrite),.psel(psel),.penable(penable),
             	 .prdata(prdata),.pwdata(pwdata),.paddr(paddr),.pready(pready));
slave dut2(.pclk(pclk),.presetn(presetn),.pwrite(pwrite),.psel(psel),.penable(penable),
               .prdata(prdata),.pwdata(pwdata),.paddr(paddr),.pready(pready));

// clk
initial begin
pclk=1'b0;
forever #5 pclk=~pclk;
end

initial
begin
#10 presetn <= 1'b0;
#20 presetn <= 1'b1;

#50 
sel <=1 ; transfer= 1;
wdata<= 8'b00011000; addr<=4'b0101;write<=1'b0;
#50 
sel <=1 ; transfer= 1;
wdata<= 8'b00011000; addr<=4'b0101;write<=1'b1;
#70 sel<=1; transfer<= 1; write<=1'b0; addr<=4'b0101;

#50 sel <=1 ; transfer= 1;
wdata<= 8'b00010100; addr<=4'b0110;write<=1'b1;
#50 sel<=1; transfer<= 1; write<=1'b0; addr<=4'b0110;

#50 sel <=1 ; transfer= 1;
wdata<= 8'b00100001; addr<=4'b0111;write<=1'b1;
#50 sel<=1; transfer<= 1; write<=1'b0; addr<=4'b0111;
#500 $finish;
end
endmodule
 
