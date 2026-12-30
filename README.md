# Task 3 – Simulate Testbench

## Objective
Simulate the digital controller testbench and compare expected and observed outputs.

## Supplied inputs
- `practice_data_original.csv` – original 16-row practice dataset, preserved unchanged.
- `data_dictionary_original.csv` – original field definitions, preserved unchanged.
- `validation_template_original.csv` – original validation template, preserved unchanged.

The supplied fields are `case_id`, `reset`, `enable`, `input_a`, `input_b`, and `expected_output`.
The practice data contains 16 records. Values are fictional/synthetic practice values.

## Design and assumptions
The combinational controller implements:

`output_y = (~reset) & enable & input_a & input_b`

- Inputs are 1-bit signals.
- Reset is treated as active-HIGH.
- No clocked behaviour is specified in the task inputs, so the design is combinational.
- Valid data inputs are binary 0 or 1.
- An `x` value represents an unknown/missing input in simulation and is not silently replaced.
- A `z` value is used as a deliberate non-binary constraint-violation simulation case. It is not a valid binary input; the resulting output is expected to be unknown (`x`).

## Testbench cases
- T01 normal: reset=0, enable=1, input_a=1, input_b=1; expected output 1.
- T02 missing/unknown: input_a=x with other enabling conditions active; expected output x.
- T03 constraint violation: input_a=z (not in allowed binary set {0,1}); expected output x.

The testbench also checks all 16 combinations from the supplied practice dataset.

## Run instructions
Use EDA Playground with Icarus Verilog:
1. Select Verilog/SystemVerilog and Icarus Verilog.
2. Put `digital_controller.v` in the design source editor.
3. Put `digital_controller_tb.v` in the testbench editor.
4. Run the simulation.
5. Save a screenshot showing the T01–T03 results, dataset checks, and final PASS/FAIL summary.

## Evidence status
The files in this package are prepared for simulation. Run the testbench in the simulator and add the actual simulator output screenshot/log before submission. Do not mark tests as passed until the observed simulator output confirms them.

## Limitations
This is a simulated digital logic exercise using supplied synthetic practice data. It does not model physical timing, metastability, hardware interfaces, or production systems.
