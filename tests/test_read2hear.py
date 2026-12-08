"""Automated tests for Read2Hear FPGA Braille decoding logic."""

import string
import unittest

from simulator.braille_decoder import BrailleDecoderFSM, encode_text_to_braille


class Read2HearTests(unittest.TestCase):
    def test_all_lowercase_letters_roundtrip(self) -> None:
        fsm = BrailleDecoderFSM()
        cells = encode_text_to_braille(string.ascii_lowercase)
        self.assertEqual(fsm.decode_stream(cells), string.ascii_lowercase)

    def test_number_prefix_and_punctuation(self) -> None:
        fsm = BrailleDecoderFSM()
        sample = "read2hear 2026, ready!"
        cells = encode_text_to_braille(sample)
        self.assertEqual(fsm.decode_stream(cells), sample)

    def test_invalid_pattern_flagged(self) -> None:
        fsm = BrailleDecoderFSM()
        ch, valid = fsm.step(0b111111)  # full 6-dot cell not mapped in Grade-1 subset
        self.assertFalse(valid)
        self.assertEqual(ch, "?")


if __name__ == "__main__":
    unittest.main()
