# Research progress — 2026-12-09

Steps 1–4: repository setup, Colab environment, logic gates, arithmetic circuits and fixed MAC experiments completed according to the author's training report. Half/full adder cell counts were not recorded. The fixed unsigned 8-bit MAC with a 32-bit accumulator yielded 543 logical cells in the author's Colab synthesis run; tool version and raw log were not supplied.

Step 5: parameterized MAC and independent parallel MAC lanes are implemented as reference RTL; simulation and synthesis results for these new configurations are pending author confirmation. The repository includes self-checking testbenches reconstructed from the lesson examples. They have not been independently executed for this commit.

Next: verify Step 5, record cell counts for 1/2/4/8 lanes and different operand widths, then automate Yosys with Python. Use the new one-lane design as the fair comparison baseline because it includes enable logic.

Limitations: generic logical cell count is not physical area, power or timing; unsigned arithmetic wraps at the accumulator width. No reduction tree, memory controller, signed quantization or trained AI model yet.
