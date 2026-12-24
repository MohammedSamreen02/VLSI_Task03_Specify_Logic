# VLSI Design Internship – Task 03: Simulate Testbench

## Project Overview
This project verifies a simulated combinational **Digital Controller** (gated 2-input AND logic with active-high `reset` and `enable` controls) using a self-checking Verilog testbench. All test vectors are derived from the supplied synthetic dataset (`practice-data.csv`).

## Repository Files
* **`practice-data.csv`**: Original supplied synthetic test vectors (`T01`–`T16`) with expected outputs.
* **`data-dictionary.csv`**: Field definitions and synthetic data descriptions.
* **`digital_controller.v`**: RTL Verilog design module under test (DUT).
* **`tb_digital_controller.v`**: Self-checking Verilog testbench covering all 16 truth-table cases plus edge-case validation (`X` and `Z` inputs).
* **`validation-template.csv`**: Recorded validation outcomes comparing expected vs. observed results.
* **`simulation_log.txt`**: Console log output generated from running the simulation.
* **`waveform.png` / `simulation_waveform.vcd`**: Timing waveform evidence from the simulation run.

## Original-to-Output Workflow
1. **Input Mapping**: Mapped the 16 synthetic records (`case_id`, `reset`, `enable`, `input_a`, `input_b`, `expected_output`) from `practice-data.csv` into an automated stimulus loop inside `tb_digital_controller.v`.
2. **Design Simulation**: Instantiated `digital_controller` in the testbench and applied each 4-bit input combination at `10 ns` intervals.
3. **Edge-Case Testing**: Added two additional validation stimuli (`VAL_T02` for missing/unknown input `1'bx` and `VAL_T03` for floating/constraint-violating input `1'bz`).
4. **Output Comparison & Logging**: Verified `out === expected` automatically in the testbench, exported results to `simulation_log.txt`, captured waveform evidence, and documented the outcomes in `validation-template.csv`.

## Tools Used
* **Editor**: Visual Studio Code (VS Code)
* **Simulator**: Icarus Verilog (`iverilog` & `vvp`)
* **Waveform Viewer**: GTKWave

## Steps to Reproduce
1. Clone or download this repository and open a terminal inside the project directory.
2. Compile the design and testbench:
   ```bash
   iverilog -o sim_output digital_controller.v tb_digital_controller.v
   ```
3. Run the simulation and generate the log and waveform dump:
   ```bash
   vvp sim_output > simulation_log.txt
   ```
4. View `simulation_log.txt` to inspect the pass/fail table, or open `simulation_waveform.vcd` in GTKWave to inspect signal transitions.

## Assumptions & Limitations
* **Synthetic Data Only**: All inputs (`T01`–`T16`) are fictional practice records as defined in `data-dictionary.csv`; no real client or production data is used.
* **Combinational Timing**: The controller is modeled as purely combinational logic with a `10 ns` settling delay between test vectors in the testbench.
* **Unknown / High-Impedance Handling**: Missing (`1'bx`) or invalid floating (`1'bz`) inputs are not silently replaced with `0` or `1`; they propagate through the logic so the reviewer can observe realistic hardware uncertainty.
