module comparator_4bit(
input  [3:0] a,
input  [3:0] b,
output reg equal,
output reg greater,
output reg less
);
always @(*) begin
    equal = (a == b) ? 1'b1 : 1'b0;
    greater = (a > b) ? 1'b1 : 1'b0;
    less = (a < b) ? 1'b1 : 1'b0;
end 
endmodule