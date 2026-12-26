`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.11.2026 09:37:37
// Design Name: 
// Module Name: fsm_tb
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


module tb_top;
reg clk;
reg btn_rst;
reg btn_step;
reg [7:0] sw;
wire [3:0] led;
top uut(
.clk(clk),
.btn_rst(btn_rst),
.btn_step(btn_step),
.sw(sw),
.led(led)
);
always #5 clk=~clk;
task display_state;
begin
$display("Time=%0t | sw=%b | State=%b",$time,sw,led);
end
endtask
task press_step;
begin
`ifdef FAST
@(posedge clk);
#1 force uut.en=1'b1;
@(posedge clk);
#1 release uut.en;
repeat(5) @(posedge clk);
`else
btn_step=1'b1;
repeat(1000100) @(posedge clk);
btn_step=1'b0;
repeat(1000100) @(posedge clk);
`endif
display_state;
end
endtask
initial begin
clk=1'b0;
btn_rst=1'b0;
btn_step=1'b0;
sw=8'b00000000;
$display("Warehouse FSM Simulation Started");
btn_rst=1'b1;
#50;
btn_rst=1'b0;
#50;
display_state;
sw[0]=1'b1;
#100;
press_step;
sw[1]=1'b1;
#100;
press_step;
sw[3]=1'b1;
#100;
press_step;
sw[4]=1'b1;
#100;
press_step;
sw[5]=1'b1;
#100;
press_step;
sw[6]=1'b1;
#100;
press_step;
sw=8'b00000000;
sw[0]=1'b1;
#100;
press_step;
sw[1]=1'b0;
#100;
press_step;
sw[2]=1'b1;
#100;
press_step;
sw[1]=1'b1;
#100;
press_step;
sw[3]=1'b1;
#100;
press_step;
sw[4]=1'b0;
#100;
press_step;
sw[3]=1'b1;
#100;
press_step;
sw[4]=1'b1;
#100;
press_step;
sw[5]=1'b0;
#100;
press_step;
sw[7]=1'b1;
#100;
press_step;
$display("Warehouse FSM Simulation Finished");
$finish;
end
endmodule
