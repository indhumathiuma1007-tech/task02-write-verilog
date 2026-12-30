# Task 02: Write Verilog

## Objective
Implement a small synthesizable logic module for a simulated digital controller.

## Files
- controller.v: Verilog source (the deliverable)
- controller_tb.v: testbench
- practice-data.csv: synthetic input, unchanged
- validation-results.csv: test results
- run-log.png: screenshot of the simulation
- waveform.vcd: signal dump from the simulation

## Workflow
Task 01 truth table -> controller.v -> controller_tb.v reads practice-data.csv -> results

## How to run (Ubuntu / GitHub Codespaces)
    sudo apt-get update && sudo apt-get install -y iverilog
    iverilog -o /tmp/sim controller.v controller_tb.v
    vvp /tmp/sim

## Decisions and assumptions
- Y = (NOT reset) AND enable AND input_a AND input_b, same as Task 01.
- Combinational logic: no clock and no stored state.
- Reset is active-high and has priority.
- Only 0 and 1 are valid. A missing input is simulated as x (unknown).
- The value 2 is rejected by the testbench, because a 1-bit port cannot hold it.

## Validation
16 practice cases, plus normal, missing-input and constraint-violation cases. See validation-results.csv and run-log.png.

## Limitations
Simulation only. Not synthesized to hardware and timing not analysed. The input rejection is in the testbench, not in the module.
