// 6-dot Braille to ASCII Lookup Table
// Bit order: braille_dots = {dot1, dot2, dot3, dot4, dot5, dot6}
// Supports lowercase a-z, space, basic punctuation, and Grade-1 number mode (# prefix + a-j -> 1-0).

module braille_lut (
    input  wire [5:0] braille_dots,
    input  wire       number_mode,
    output reg  [7:0] ascii_char,
    output reg        is_number_prefix,
    output reg        is_letter_prefix,
    output reg        valid_cell
);
    always @(*) begin
        ascii_char       = 8'h3F; // '?'
        is_number_prefix = 1'b0;
        is_letter_prefix = 1'b0;
        valid_cell       = 1'b1;

        case (braille_dots)
            6'b000000: ascii_char = 8'h20; // ' ' (space)
            6'b001111: begin
                ascii_char       = 8'h23; // '#' number sign prefix
                is_number_prefix = 1'b1;
            end
            6'b000011: begin
                ascii_char       = 8'h00; // letter sign (dots 5,6) exits number mode
                is_letter_prefix = 1'b1;
            end
            6'b010000: ascii_char = 8'h2C; // ','
            6'b010011: ascii_char = 8'h2E; // '.'
            6'b011001: ascii_char = 8'h3F; // '?'
            6'b011010: ascii_char = 8'h21; // '!'

            // Letters a-j (also digits 1-9, 0 when number_mode is active)
            6'b100000: ascii_char = number_mode ? 8'h31 : "a"; // 1 / a
            6'b110000: ascii_char = number_mode ? 8'h32 : "b"; // 2 / b
            6'b100100: ascii_char = number_mode ? 8'h33 : "c"; // 3 / c
            6'b100110: ascii_char = number_mode ? 8'h34 : "d"; // 4 / d
            6'b100010: ascii_char = number_mode ? 8'h35 : "e"; // 5 / e
            6'b110100: ascii_char = number_mode ? 8'h36 : "f"; // 6 / f
            6'b110110: ascii_char = number_mode ? 8'h37 : "g"; // 7 / g
            6'b110010: ascii_char = number_mode ? 8'h38 : "h"; // 8 / h
            6'b010100: ascii_char = number_mode ? 8'h39 : "i"; // 9 / i
            6'b010110: ascii_char = number_mode ? 8'h30 : "j"; // 0 / j

            // Letters k-z
            6'b101000: ascii_char = "k";
            6'b111000: ascii_char = "l";
            6'b101100: ascii_char = "m";
            6'b101110: ascii_char = "n";
            6'b101010: ascii_char = "o";
            6'b111100: ascii_char = "p";
            6'b111110: ascii_char = "q";
            6'b111010: ascii_char = "r";
            6'b011100: ascii_char = "s";
            6'b011110: ascii_char = "t";
            6'b101001: ascii_char = "u";
            6'b111001: ascii_char = "v";
            6'b010111: ascii_char = "w";
            6'b101101: ascii_char = "x";
            6'b101111: ascii_char = "y";
            6'b101011: ascii_char = "z";

            default: begin
                ascii_char = 8'h3F;
                valid_cell = 1'b0;
            end
        endcase
    end
endmodule
