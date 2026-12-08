module counter(input clk, rst, output reg [3:0] q);
  always @(posedge clk) q <= rst ? 0 : q + 1;
endmodule

module tb;
  reg clk = 0, rst = 1;
  wire [3:0] q;
  counter dut(clk, rst, q);
  always #5 clk = ~clk;
  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb);
    #12 rst = 0;
    #100 $display("q = %d", q); $finish;
  end
endmodule