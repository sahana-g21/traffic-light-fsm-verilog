module traffic_light (
input wire clk,
input wire rst,
output reg red,
output reg green,
output reg yellow
);

parameter RED_STATE = 2'b00;
parameter GREEN_STATE = 2'b01;
parameter YELLOW_STATE = 2'b10;

reg [1:0] current_state, next_state;
reg [2:0] count;

always @(posedge clk or posedge rst) begin
if (rst) begin
current_state <= RED_STATE;
count <= 3'd0;
end
else begin
if (current_state == RED_STATE && count == 3'd3) begin
current_state <= next_state;
count <= 3'd0;
end
else if (current_state == GREEN_STATE && count == 3'd3) begin
current_state <= next_state;
count <= 3'd0;
end
else if (current_state == YELLOW_STATE && count == 3'd1) begin
current_state <= next_state;
count <= 3'd0;
end
else begin
count <= count + 1;
end
end
end

always @(*) begin
case (current_state)
RED_STATE: next_state = GREEN_STATE;
GREEN_STATE: next_state = YELLOW_STATE;
YELLOW_STATE: next_state = RED_STATE;
default: next_state = RED_STATE;
endcase
end

always @(*) begin
red = 0;
green = 0;
yellow = 0;
case (current_state)
RED_STATE: red = 1;
GREEN_STATE: green = 1;
YELLOW_STATE: yellow = 1;
default: red = 1;
endcase
end

endmodule