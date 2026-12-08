# Read2Hear — Real-Time Braille Reader with FPGA

> **Project Domain:** Assistive Technology & Embedded Systems (FPGA / Verilog HDL)

**Read2Hear** is a real-time assistive device that detects raised 6-dot Braille patterns using tactile/optical sensors, decodes them in hardware on an **FPGA** via a Verilog HDL lookup table and finite state machine (FSM), and streams the resulting ASCII text over UART to a **Text-to-Speech (TTS)** module for instant audio playback.

---

## System Architecture

```mermaid
flowchart LR
    SENS["Tactile / Optical 6-Dot Braille Sensor"] --> COND["Signal Conditioning (Op-Amp / Filters)"]
    COND -->|6-bit Braille Cell| FPGA["FPGA Core (Verilog HDL LUT + FSM)"]
    CTRL["Control Switches / Next-Cell Strobe"] --> FPGA
    FPGA -->|UART ASCII Stream| TTS["Text-to-Speech Module (Emic 2 / APR9600)"]
    TTS --> SPK["Audio Output / Speaker"]
```

---

## Repository Structure

```text
read2hear-fpga/
├── README.md
├── .gitignore
├── docs/
│   ├── PROJECT_DETAILS.md         # Abstract, literature review, methodology, applications, references
│   └── HARDWARE_AND_WIRING.md     # FPGA board, sensors, TTS module, and software toolchain
├── rtl/
│   ├── braille_lut.v              # 6-dot Braille to ASCII combinational LUT + number mode
│   ├── uart_tts_tx.v              # 9600-baud UART TX driver for TTS voice module
│   └── braille_decoder_top.v      # Top-level debounced FSM decoder & TTS streamer
├── tb/
│   └── read2hear_tb.v             # Verilog HDL simulation testbench
├── simulator/
│   ├── __init__.py
│   └── braille_decoder.py         # Bit-accurate Python behavioral model & CLI demo
└── tests/
    └── test_read2hear.py          # Automated verification for A-Z, 0-9, punctuation & streams
```

---

## Quickstart

### 1. Run Automated Verification Tests

```powershell
python -m unittest discover -s tests -v
```

### 2. Run the Braille-to-Text Behavioral Simulator CLI

```powershell
python -m simulator.braille_decoder --text "hello 2026"
```

### 3. Synthesize / Simulate in Vivado or Quartus

Load `rtl/braille_lut.v`, `rtl/uart_tts_tx.v`, and `rtl/braille_decoder_top.v` as design sources and `tb/read2hear_tb.v` as the simulation testbench.
