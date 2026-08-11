module traffic_light_tb;

reg clk, rst;
wire red, green, yellow;

traffic_light uut (.clk(clk),.rst(rst),.red(red),.green(green),.yellow(yellow));

initial clk = 0;
always #5 clk = ~clk;

initial begin
$dumpfile("traffic_dump.vdc");
$dumpvars(0, traffic_light_tb);
end

initial begin
rst = 1;
#20;
rst = 0;

#300;

$display("Simulation complete");
$finish;
end

initial begin
$monitor("Time=%0t | clk=%b rst=%b | RED=%b GREEN=%b YELLOW=%b",$time, clk, rst, red, green, yellow);
end

endmodule
