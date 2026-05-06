`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.08.2024 12:02:12
// Design Name: 
// Module Name: apb master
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


module apbmaster(input pclk,presetn,sel,write,
input [7:0] wdata,
input [3:0] addr,
input pready,
input [7:0] prdata,
output reg [7:0] pwdata,
output reg [3:0] paddr,
output reg pwrite,psel,penable,transfer);

reg [1:0] state,next_state;

parameter idle=2'b00, setup=2'b01, access= 2'b10;

// reset
always @(posedge pclk)
begin
if(presetn)
state<=idle;
else
state<=next_state;
end

// next state logic
always @ (posedge pclk)
begin
case(state)
idle:begin
if(transfer)
next_state <= setup;
else 
next_state <= idle; end

setup: begin
next_state<= access; end

access: begin
if (pready  && transfer)
next_state <= setup;
else if (pready && !transfer)
next_state <= idle;
else 
next_state <= access; end
endcase
end

//assign
always @ (posedge pclk)
begin
case(state)
idle:begin
 psel <= sel;
 pwrite<=write;
 penable <= 1'bx;
 pwdata <=wdata;
 paddr <= addr; end

setup: begin
 psel <= sel;
 pwrite<=write;
 penable <= 1'b0;
 pwdata <=wdata;
 paddr <= addr; end

access: begin
 psel <= sel;
 pwrite<=write;
 penable <= 1'b1;
 pwdata <=wdata;
 paddr <= addr; end
endcase
end
endmodule

module slave (input pclk, presetn, psel, penable,pwrite,
input [3:0] paddr,
input [7:0] pwdata,
output reg [7:0]prdata,
output reg pready);

reg [7:0] mem [15:0];

always @(posedge pclk)
begin

if(presetn)
pready<=1'b0;
else begin
if (penable && psel)
pready <= 1'b1;
 if (pwrite)
  mem[paddr] <= pwdata;
 else if (!pwrite)
  prdata <= mem[paddr];
end

end
endmodule
