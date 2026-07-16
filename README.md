# FPGA Digital Clock on Basys3

A fully functional, synthesizable digital clock implemented in Verilog and deployed on the Xilinx Basys3 FPGA board. The design utilizes a frequency divider to derive a precise 1 Hz signal from the onboard 100 MHz oscillator, maintaining accurate time tracking for hours, minutes, and seconds.

---

## 🛠️ Features
* **Timekeeping:** Tracks hours (24-hour format), minutes, and seconds.
* **Hardware Display:** Multiplexes time data onto the Basys3 onboard 4-digit, 7-segment display.
* **Time Adjustment Mode:** Integrated button debouncing logic allows users to manually set the hours and minutes using onboard push buttons.
* **Reset Functionality:** Synchronous system reset to clear time registers back to `00:00:00`.

---

## 📐 Architecture & Block Diagram

The design follows a modular structural architecture split into distinct functional blocks:

1. **Clock Divider:** Scales the 100 MHz system clock down to a 1 Hz enable signal for timekeeping, and a ~1 kHz signal for 7-segment display multiplexing.
2. **Time Registers / Counter Core:** Handles the sequential logic for counting seconds (0-59), minutes (0-59), and hours (0-23).
3. **Debounce Module:** Cleans up mechanical button noise for stable manual time adjustment inputs.
4. **7-Segment Controller:** Decodes binary-coded decimal (BCD) values into 7-segment patterns and rapidly multiplexes the common anode display to eliminate flicker.


---

## 📂 Repository Structure

```text
├── rtl/                  # Verilog source code
│   ├── top_digital_clock.v
│   ├── clock_divider.v
│   ├── time_counter.v
│   ├── debounce.v
│   └── seven_seg_controller.v
├── constraints/          # Target hardware constraints
│   └── basys3_constraints.xdc
├── sim/                  # Testbench and simulation configurations
│   └── tb_top_digital_clock.v
└── README.md
