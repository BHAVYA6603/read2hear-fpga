`timescale 1ns/1ps

module read2hear_tb;
    reg        clk = 1'b0;
    reg        rst = 1'b1;
    reg  [5:0] braille_dots = 6'b0;
    reg        cell_strobe = 1'b0;
    wire [7:0] decoded_ascii;
    wire       uart_tx;
    wire       tts_busy;
    wire       valid_led;

    braille_decoder_top #(
        .CLK_FREQ_HZ (1_000_000),
        .BAUD_RATE   (100_000)
    ) dut (
        .clk           (clk),
        .rst           (rst),
        .braille_dots  (braille_dots),
        .cell_strobe   (cell_strobe),
        .decoded_ascii (decoded_ascii),
        .uart_tx       (uart_tx),
        .tts_busy      (tts_busy),
        .valid_led     (valid_led)
    );

    always #5 clk = ~clk;

    task send_cell(input [5:0] pattern);
        begin
            @(negedge clk);
            braille_dots = pattern;
            cell_strobe  = 1'b1;
            @(negedge clk);
            cell_strobe  = 1'b0;
            repeat (140) @(posedge clk);
        end
    endtask

    initial begin
        #30 rst = 1'b0;
        send_cell(6'b110010); // 'h'
        send_cell(6'b010100); // 'i'
        send_cell(6'b000000); // ' '
        send_cell(6'b001111); // '#' number mode
        send_cell(6'b110000); // '2'
        #200 $finish;
    end
endmodule
