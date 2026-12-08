# Read2Hear — Hardware & Software Reference

## Hardware Involved
- **FPGA Development Board:** Xilinx Spartan / Artix-7 or Intel/Altera DE0
- **Braille Input Module:** 6-channel tactile micro-switches or IR optical dot sensor array
- **Signal Conditioning Circuit:** Op-amp comparators and RC debouncing filters
- **Text-to-Speech (TTS) Module:** Emic 2 (UART ASCII-to-Speech) or APR9600 voice playback IC
- **Audio Output:** Mini speaker / 3.5 mm headphone amplifier
- **Power Supply:** Portable regulated DC battery pack (`5V` / `3.3V`)
- **Control Switches:** Cell-capture strobe button and reset switch

## Software & HDL Toolchain
- **HDL:** Verilog HDL (`rtl/`)
- **Synthesis & Simulation:** Xilinx ISE / Vivado or Intel Quartus II
- **Behavioral Verification:** Python 3 behavioral decoder & unit test suite (`simulator/`, `tests/`)
