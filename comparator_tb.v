module comparator_tb;
reg [3:0] a;    
reg [3:0] b;
wire equal;
wire greater;
wire less;
comparator_4bit uut (
    .a(a),
    .b(b),
    .equal(equal),
    .greater(greater),
    .less(less) 
);
initial begin
    $dumpfile("comparator_tb.vcd");
    $dumpvars(0, comparator_tb);
    // Test case 1: a = 4'b0000, b = 4'b0000
    a = 4'b0000; b = 4'b0000; #10;
    $display("Test case 1: a = %b, b = %b, equal = %b, greater = %b, less = %b", a, b, equal, greater, less);

    // Test case 2: a = 4'b1010, b = 4'b0101
    a = 4'b1010; b = 4'b0101; #10;
    $display("Test case 2: a = %b, b = %b, equal = %b, greater = %b, less = %b", a, b, equal, greater, less);

    // Test case 3: a = 4'b0110, b = 4'b1001
    a = 4'b0110; b = 4'b1001; #10;
    $display("Test case 3: a = %b, b = %b, equal = %b, greater = %b, less = %b", a, b, equal, greater, less);

    // Test case 4: a = 4'b1111, b = 4'b1111
    a = 4'b1111; b = 4'b1111; #10;
    $display("Test case 4: a = %b, b = %b, equal = %b, greater = %b, less = %b", a, b, equal, greater, less);

    // Test case 5: a = 4'b0001, b = 4'b0010
    a = 4'b0001; b = 4'b0010; #10;
    $display("Test case 5: a = %b, b = %b, equal = %b, greater = %b, less = %b", a, b, equal, greater, less);
end
endmodule
