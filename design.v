// Enter RTL Code
module mux_5_1(
    input [4:0]i,
    input [2:0]sel,
    output reg y
);

always @(*) begin
    case(sel)
      3'b000 : y = i[0];
      3'b001 : y = i[1];
      3'b010 : y = i[2];
      3'b011 : y = i[3];
      3'b100 : y = i[4];
      default : y = 0;
    endcase
end
endmodule

