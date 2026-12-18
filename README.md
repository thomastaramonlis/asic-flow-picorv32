# ASIC Synthesis and Place-and-Route Flow (PicoRV32)

Coursework on the digital ASIC flow with Cadence tools, from RTL synthesis to place and route, for the PicoRV32 (RISC-V) core. Course: Digital Systems, AUTH, 2024/25.

## Flow

- **Synthesis:** Cadence Genus, GPDK045 standard-cell library (`gsclib045`), SDC timing constraints (`restrictions.sdc`).
- **Physical design:** Cadence Innovus (`start_innovus` scripts). Pad ring generated with a Python script (`pads/pads_script.py`) for the `picorv32_wb` wrapper.
- **Low-power synthesis (Exercise 9):** high power effort, dynamic-power optimization, clock gating.
- **Design for testability (Exercise 9):** muxed-scan DFT, scan DFF mapping, test clock and test signal identification.
- **Equivalence check (Exercise 7):** Cadence Conformal LEC between RTL and the synthesized netlist.

## Structure

| Folder | Contents |
|---|---|
| `exercise1` – `exercise9` | Genus and Innovus TCL scripts and constraints for each exercise |
| `pads/` | Python script that generates the pad list for the wrapper |

Log files and netlists from the tool runs are not included.

## Requirements

- Cadence Genus and Innovus (course server)
- The PicoRV32 source (`picorv32.v`) from https://github.com/YosysHQ/picorv32, placed in the folder where the scripts run

## Author

Thomas Taramonlis (AEM 10713), Electrical and Computer Engineering, Aristotle University of Thessaloniki
