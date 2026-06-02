module mux_tb;
  reg [4:0]i;
  reg [2:0]sel;
  wire y;

mux_5_1 dut(.i(i), .sel(sel), .y(y));

initial begin
    i = 5'b10101;

    sel = 3'b000;
    #10; sel = 3'b001;
    #10; sel = 3'b010;
    #10; sel = 3'b011;
    #10; sel = 3'b100;

    $finish;
end

initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, mux_tb);
end
endmodule
