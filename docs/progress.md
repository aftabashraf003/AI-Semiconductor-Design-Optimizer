# Research progress — 2026-12-09

Reviewed saved outputs in the author's uploaded notebook `01_Digital_Hardware_Fundamentals.ipynb` (37 cells). Environment: Linux x86_64, Python 3.13.18, Icarus Verilog 12.0, Yosys 0.33 (git sha1 2584903a060).

Steps 1–4: saved simulations show correct AND, XOR, half-adder and full-adder truth tables. Yosys generic cell counts: 1, 1, 2, 5 respectively. The fixed unsigned 8-bit MAC with 32-bit accumulator synthesized to 543 cells, including 32 synchronous-reset flip-flops and 511 combinational cells. The independent dot-product simulation returned 6, 14, 19. All five synthesis logs report zero CHECK problems. These outputs were reviewed, not independently rerun.

Step 5: parameterized MAC source was written in the notebook. No saved parameterized MAC simulation, parallel accelerator simulation or design sweep results are present. Reference parallel RTL and self-checking testbenches are available in the repository but are not independently validated.

Next: complete Step 5 verification and synthesis sweeps, then automate Yosys with Python. Use the new one-lane design as the fair baseline because it includes enable logic.

Limitations: generic logical cell count is not physical area, power or timing; unsigned arithmetic wraps at accumulator width. No reduction tree, memory controller, signed quantization or trained AI model yet.
