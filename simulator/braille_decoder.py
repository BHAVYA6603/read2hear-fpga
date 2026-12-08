"""Bit-accurate Python model of the Read2Hear FPGA 6-dot Braille LUT and FSM."""

import argparse

# Bit pattern: (d1, d2, d3, d4, d5, d6) encoded as 6-bit integer 0b[d1][d2][d3][d4][d5][d6]
BRAILLE_TO_CHAR: dict[int, str] = {
    0b000000: " ",
    0b010000: ",",
    0b010011: ".",
    0b011001: "?",
    0b011010: "!",
    0b100000: "a",
    0b110000: "b",
    0b100100: "c",
    0b100110: "d",
    0b100010: "e",
    0b110100: "f",
    0b110110: "g",
    0b110010: "h",
    0b010100: "i",
    0b010110: "j",
    0b101000: "k",
    0b111000: "l",
    0b101100: "m",
    0b101110: "n",
    0b101010: "o",
    0b111100: "p",
    0b111110: "q",
    0b111010: "r",
    0b011100: "s",
    0b011110: "t",
    0b101001: "u",
    0b111001: "v",
    0b010111: "w",
    0b101101: "x",
    0b101111: "y",
    0b101011: "z",
}

NUMBER_PREFIX = 0b001111
LETTER_PREFIX = 0b000011
NUMBER_MAP: dict[str, str] = {
    "a": "1",
    "b": "2",
    "c": "3",
    "d": "4",
    "e": "5",
    "f": "6",
    "g": "7",
    "h": "8",
    "i": "9",
    "j": "0",
}

CHAR_TO_BRAILLE: dict[str, int] = {ch: bits for bits, ch in BRAILLE_TO_CHAR.items()}
DIGIT_TO_LETTER: dict[str, str] = {digit: letter for letter, digit in NUMBER_MAP.items()}


class BrailleDecoderFSM:
    """Behavioral replica of rtl/braille_decoder_top.v."""

    def __init__(self) -> None:
        self.number_mode = False

    def reset(self) -> None:
        self.number_mode = False

    def step(self, braille_dots: int) -> tuple[str | None, bool]:
        """Decode one 6-dot Braille cell; returns (ascii_char_or_None, valid)."""
        if braille_dots == NUMBER_PREFIX:
            self.number_mode = True
            return None, True

        if braille_dots == LETTER_PREFIX:
            self.number_mode = False
            return None, True

        if braille_dots == 0b000000:
            self.number_mode = False
            return " ", True

        ch = BRAILLE_TO_CHAR.get(braille_dots)
        if ch is None:
            return "?", False

        if self.number_mode and ch in NUMBER_MAP:
            return NUMBER_MAP[ch], True
        return ch, True

    def decode_stream(self, cells: list[int]) -> str:
        out: list[str] = []
        for cell in cells:
            ch, valid = self.step(cell)
            if ch is not None and valid:
                out.append(ch)
        return "".join(out)


def encode_text_to_braille(text: str) -> list[int]:
    """Encode ASCII text into 6-dot Braille cells (inserting # prefix for numbers)."""
    cells: list[int] = []
    in_number = False
    for ch in text.lower():
        if ch in DIGIT_TO_LETTER:
            if not in_number:
                cells.append(NUMBER_PREFIX)
                in_number = True
            cells.append(CHAR_TO_BRAILLE[DIGIT_TO_LETTER[ch]])
        else:
            if in_number and ch in "abcdefghij":
                cells.append(LETTER_PREFIX)
                in_number = False
            elif ch == " ":
                in_number = False
            if ch in CHAR_TO_BRAILLE:
                cells.append(CHAR_TO_BRAILLE[ch])
    return cells


def main() -> None:
    parser = argparse.ArgumentParser(description="Read2Hear FPGA Braille-to-ASCII Simulator")
    parser.add_argument("--text", default="read2hear 2026", help="Text to encode and decode via FSM")
    args = parser.parse_args()

    cells = encode_text_to_braille(args.text)
    fsm = BrailleDecoderFSM()
    decoded = fsm.decode_stream(cells)
    print(f"Input Text   : {args.text}")
    print(f"Braille Cells: {[format(c, '06b') for c in cells]}")
    print(f"FPGA Decoded : {decoded}")


if __name__ == "__main__":
    main()
