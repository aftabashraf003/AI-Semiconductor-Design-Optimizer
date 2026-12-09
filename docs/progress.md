# Research progress — 2026-12-09

Reviewed saved outputs in the author's uploaded notebook `01_Digital_Hardware_Fundamentals.ipynb` (37 cells). Environment: Linux x86_64, Python 3.13.18, Icarus Verilog 12.0, Yosys 0.33 (git sha1 2584903a060).

Steps 1–4: saved simulations show correct AND, XOR, half-adder and full-adder truth tables. Yosys generic cell counts: 1, 1, 2, 5 respectively. The fixed unsigned 8-bit MAC with 32-bit accumulator synthesized to 543 cells, including 32 synchronous-reset flip-flops and 511 combinational cells. The independent dot-product simulation returned 6, 14, 19. All five synthesis logs report zero CHECK problems. These outputs were reviewed, not independently rerun.

Step 5: parameterized MAC source was written in the notebook. No saved parameterized MAC simulation, parallel accelerator simulation or design sweep results are present. Reference parallel RTL and self-checking testbenches are available in the repository but are not independently validated.

Next: complete Step 5 verification and synthesis sweeps, then automate Yosys with Python. Use the new one-lane design as the fair baseline because it includes enable logic.

Limitations: generic logical cell count is not physical area, power or timing; unsigned arithmetic wraps at accumulator width. No reduction tree, memory controller, signed quantization or trained AI model yet.

## Evening session — 2026-12-09

- Cells 23–27: author reported successful parameterized MAC simulation (12, 42, 42 with enable off, 48, 0 on reset) and four-lane accelerator simulation (6, 8, 5, 6).
- Cells 28–33: author reported corrected generic cell counts listed in results/synthesis_results.csv. Discard earlier 48/100 intermediate or incorrect counts and superseded 842 count. Actual current logs/version not supplied; values are author-reported.
- Cell 34: generated 120 combinations of DATA_WIDTH [4,6,8,10,12,16], ACC_WIDTH [16,24,32,48,64], NUM_PE [1,2,4,8].
- Cell 35: 104 accepted, 16 rejected under ACC_WIDTH >= 2 * DATA_WIDTH (single full product only).
- Cell 36: author confirmed Python synthesis function definition executed. JSON-based counting replaces manual log extraction.
- Cell 37: six-case reference validation code provided; execution/results not confirmed. Resume here before Cell 38 (batch synthesis).

Repository adaptation uses standard-library Python, paths relative to repository root, temporary netlists, and CSV output. Not independently run; no fabricated validation results. Current notebook and logs have not been uploaded in this update. No ML model or physical PPA measurements yet.
