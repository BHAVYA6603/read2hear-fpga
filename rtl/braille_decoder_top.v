// Top-Level Read2Hear FPGA Braille-to-Speech Controller
module braille_decoder_top #(
    parameter integer CLK_FREQ_HZ = 100_000_000,
    parameter integer BAUD_RATE   = 9600
) (
    input  wire       clk,
    input  wire       rst,
    input  wire [5:0] braille_dots,
    input  wire       cell_strobe,
    output reg  [7:0] decoded_ascii,
    output wire       uart_tx,
    output wire       tts_busy,
    output reg        valid_led
);
    reg        number_mode = 1'b0;
    reg        strobe_prev = 1'b0;
    reg        tx_start    = 1'b0;
    reg  [7:0] tx_byte     = 8'd0;

    wire [7:0] lut_ascii;
    wire       is_num_prefix;
    wire       is_let_prefix;
    wire       lut_valid;

    braille_lut u_lut (
        .braille_dots     (braille_dots),
        .number_mode      (number_mode),
        .ascii_char       (lut_ascii),
        .is_number_prefix (is_num_prefix),
        .is_letter_prefix (is_let_prefix),
        .valid_cell       (lut_valid)
    );

    uart_tts_tx #(
        .CLK_FREQ_HZ (CLK_FREQ_HZ),
        .BAUD_RATE   (BAUD_RATE)
    ) u_uart (
        .clk      (clk),
        .rst      (rst),
        .tx_start (tx_start),
        .tx_data  (tx_byte),
        .tx_line  (uart_tx),
        .tx_busy  (tts_busy)
    );

    wire strobe_rising = cell_strobe && !strobe_prev;

    always @(posedge clk) begin
        if (rst) begin
            strobe_prev   <= 1'b0;
            number_mode   <= 1'b0;
            tx_start      <= 1'b0;
            tx_byte       <= 8'd0;
            decoded_ascii <= 8'd0;
            valid_led     <= 1'b0;
        end else begin
            strobe_prev <= cell_strobe;
            tx_start    <= 1'b0;

            if (strobe_rising && !tts_busy) begin
                valid_led <= lut_valid;
                if (is_num_prefix) begin
                    number_mode <= 1'b1;
                end else if (is_let_prefix) begin
                    number_mode <= 1'b0;
                end else begin
                    if (braille_dots == 6'b000000) begin
                        number_mode <= 1'b0;
                    end
                    if (lut_valid) begin
                        decoded_ascii <= lut_ascii;
                        tx_byte       <= lut_ascii;
                        tx_start      <= 1'b1;
                    end
                end
            end
        end
    end
endmodule
