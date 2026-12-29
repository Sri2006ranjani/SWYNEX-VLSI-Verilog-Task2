# SWYNEX VLSI Design Internship – Task 2

## Project Title
Digital Controller Validation Using Verilog

## Objective
To design and simulate a small synthesizable digital logic module using Verilog and validate its output against the supplied practice data.

## Tools Used
- EDA Playground
- Icarus Verilog Simulator
- Verilog HDL
- Visual Studio Code

## Input Data
The supplied practice dataset contains 16 test cases with these fields:
- case_id
- reset
- enable
- input_a
- input_b
- expected_output

## Design Description
The digital controller uses four inputs:
- reset
- enable
- input_a
- input_b

The output is HIGH only when reset is LOW and all the other inputs are HIGH.

**Logic expression:**

`output_signal = (~reset) & enable & input_a & input_b`

## Validation
- Tested all 16 supplied input combinations.
- 16 tests passed.
- 0 tests failed.
- Missing-input simulation produced an unknown (`X`) output.
- Constraint-violation simulation using a high-impedance (`Z`) input produced an unknown (`X`) output.

## Assumptions
- Inputs are one-bit signals.
- Reset is active HIGH and forces the output LOW.
- Enable is active HIGH.
- The design is combinational logic.

## Limitations
- This is a simulation-based educational project.
- No physical hardware implementation was performed.
- Unknown and high-impedance values are simulation conditions, not normal binary input values.

## Workflow
1. Reviewed the supplied practice dataset.
2. Identified the required logic relationship.
3. Implemented the Verilog module.
4. Created a testbench.
5. Simulated all 16 input combinations.
6. Performed additional validation tests.
7. Recorded the results and saved simulation evidence.

## Conclusion
The digital controller was successfully implemented and simulated. All 16 supplied test cases passed, and the additional validation conditions were documented.