# Read2Hear: Real-Time Braille Reader with FPGA — Project Details

## 1. Abstract

Read2Hear is a portable assistive device that converts printed Braille text into speech in real time using FPGA hardware. Tactile or optical sensors detect raised Braille dot patterns, which are conditioned and decoded inside the FPGA through parallel combinational lookup and state-machine logic. Decoded ASCII characters are streamed to a Text-to-Speech (TTS) module, enabling visually impaired users to listen to Braille content with minimal latency and low power consumption.

---

## 2. Introduction & Motivation

- **Accessibility Gap:** Physical Braille books are bulky, expensive, and unavailable for many printed educational materials.
- **Limitations of Existing Systems:** Software-based OCR or general-purpose microcontroller pipelines can suffer from latency, lighting sensitivity, or higher power consumption.
- **Why FPGA:** FPGAs offer parallel, deterministic hardware decoding, low latency, reconfigurability for multiple languages/grades, and compact battery-powered operation.

---

## 3. Literature Survey

| Ref | Title & Author | Technique Used | Pros | Cons |
| :--- | :--- | :--- | :--- | :--- |
| 1 | *Braille Recognition System* — R. Babu et al. | Image Processing using OpenCV | Cost-effective; accurate in good lighting | Fails in low light; slower than real time |
| 2 | *Electronic Reading Aid for the Blind* — D. Singh | IR sensors with Arduino | Low cost; easy to build | Limited range and resolution |
| 3 | *Speech Output for Braille System* — M. Sharma | Braille-to-speech via Raspberry Pi | Good integration with TTS modules | Higher power consumption |
| 4 | *Smart Braille Reader* — T. Iqbal | Tactile sensor matrix and MCU | Real-time reading | Less scalable for multiple lines |
| 5 | *Braille Converter System* — N. Kumar | Python GUI with Braille image detection | Easy-to-use software interface | Requires PC or laptop |
| 6 | *FPGA-Based Speech Generator* — A. Verma | Verilog HDL on Xilinx FPGA | Fast parallel processing | Requires HDL expertise |
| 7 | *Optical Braille Recognition* — J. Wilson | OCR with camera and Python | Works on scanned documents | Not ideal for tactile dots |
| 8 | *Wearable Braille Reader* — S. Das | Glove-based sensor with Bluetooth | Hands-free operation | Sensor misalignment issues |
| 9 | *Smart Book Reader for Visually Impaired* — H. Patel | OCR + TTS on Raspberry Pi | Reads printed books | Not suitable for Braille |
| 10 | *FPGA-Based Assistive System for Blind* — K. Reddy | FPGA + voice synthesis module | Low latency; high reliability | Higher initial FPGA board cost |

---

## 4. Objectives

1. Design a real-time Braille-to-speech converter on an FPGA.
2. Detect 6-dot Braille cells accurately via tactile or optical input.
3. Decode Braille patterns into ASCII characters using Verilog HDL lookup and state-machine logic.
4. Stream decoded characters to a voice synthesis / TTS module for audio playback.
5. Keep the embedded design compact, low-power, and portable.

---

## 5. Existing Method vs. Proposed Method

- **Existing Methods:** OpenCV Optical Braille Recognition (lighting-dependent), piezoelectric/capacitive tactile matrices, and microcontroller-based IR readers (slower sequential polling).
- **Proposed Method:**
  1. **Braille Input Detection:** 6-channel tactile/optical dot array + op-amp signal conditioning.
  2. **FPGA Signal Processing:** Verilog HDL debounced capture + combinational 6-dot Braille LUT + number-mode FSM.
  3. **Audio Conversion:** UART transmission to a hardware Text-to-Speech IC/module (`Emic 2` / `APR9600`) driving a speaker.
  4. **Verification:** Testbench simulation and multi-sample Braille validation.

---

## 6. Applications & Advantages

- **Applications:** Independent Braille reading, special education schools, public libraries and kiosks, portable daily assistive devices.
- **Advantages:** Real-time hardware decoding, low power draw for battery operation, compact portability, and lower cost than commercial refreshable Braille displays.

---

## 7. References

1. R. Babu et al., "Braille Recognition System Using Image Processing," *IJCA*, vol. 132, no. 5, pp. 20–24, Dec. 2015.
2. D. Singh, "Electronic Reading Aid for the Blind Using IR Sensors," *IJAREEIE*, vol. 4, no. 9, pp. 8192–8196, Sept. 2016.
3. M. Sharma, "Speech Output System for Braille Reading," *IJETR*, vol. 5, no. 3, pp. 12–15, March 2017.
4. T. Iqbal, "Smart Braille Reader Using Microcontroller," *IJSER*, vol. 7, no. 11, pp. 88–91, Nov. 2016.
5. N. Kumar, "Braille Converter System Using Image Processing," *IJSRCSE*, vol. 5, no. 2, pp. 25–30, April 2017.
6. A. Verma, "FPGA-Based Text-to-Speech Generator," *Proc. IEEE Int. Conf. on VLSI Systems*, pp. 212–216, 2018.
7. J. Wilson, "Optical Braille Recognition with Python and OpenCV," *IJETT*, vol. 60, no. 3, pp. 143–147, 2018.
8. S. Das, "Wearable Glove-Based Braille Reader Using Bluetooth," *IJETT*, vol. 63, no. 1, pp. 45–48, 2019.
9. H. Patel, "Smart Book Reader for Visually Impaired Using Raspberry Pi," *IRJET*, vol. 6, no. 4, pp. 1496–1500, April 2019.
10. K. Reddy, "FPGA-Based Assistive System for Visually Impaired," *IJETAE*, vol. 10, no. 2, pp. 31–36, Feb. 2020.
