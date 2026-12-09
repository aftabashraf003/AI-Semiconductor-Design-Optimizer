# AI-Driven Semiconductor Design Optimizer

## Overview

An independent research project exploring the application of artificial intelligence to semiconductor design automation, hardware architecture optimization, and virtual prototyping.

The project aims to combine electronic design automation (EDA), machine learning surrogate models, and Bayesian optimization to accelerate hardware design-space exploration.

## Research Objectives

- Develop a configurable hardware accelerator using Verilog.
- Automate RTL simulation and synthesis using Python.
- Generate reproducible semiconductor design datasets.
- Predict hardware performance using machine learning.
- Apply Bayesian optimization to design-space exploration.
- Investigate power, performance, and area (PPA) trade-offs.
- Validate AI-generated recommendations using EDA tools.

## Proposed Architecture

```
Hardware Configuration
        |
        v
Verilog RTL Design
        |
        v
Simulation and Synthesis
        |
        v
Design Metrics Dataset
        |
        v
Machine Learning Surrogate Model
        |
        v
Bayesian Optimization
        |
        v
Hardware Design Validation
```

## Technology Stack

- Python
- Verilog HDL
- Icarus Verilog
- Yosys
- OpenROAD (planned)
- NumPy and Pandas
- Scikit-learn
- XGBoost
- Optuna
- Matplotlib
- Streamlit
- Google Colab
- GitHub Actions

## Research Questions

1. Can machine learning accurately predict hardware design metrics?
2. Can Bayesian optimization reduce the number of synthesis evaluations?
3. What trade-offs exist between hardware complexity, performance, and energy efficiency?
4. How effectively can surrogate models support early-stage semiconductor architecture exploration?

## Project Roadmap

- [x] Basic MAC hardware and arithmetic circuits
- [x] Basic RTL simulation (saved Colab outputs reviewed)
- [x] Configurable parallel accelerator: initial functional tests (author-reported)
- [ ] Automated synthesis pipeline (implemented; reference validation pending)
- [ ] Design dataset generation
- [ ] Machine learning surrogate modelling
- [ ] Bayesian optimization
- [ ] Pareto frontier analysis
- [ ] Virtual hardware demonstrator
- [ ] Experimental validation
- [ ] Technical research report

## Project Status

**Current phase: automated design-space exploration (Step 6, Cell 37 validation pending).**

| Milestone | Status |
|---|---|
| Digital logic and arithmetic RTL | Completed (saved notebook outputs reviewed) |
| Fixed 8-bit MAC | Simulated and synthesized (saved notebook outputs reviewed) |
| Parameterized MAC and parallel accelerator | Initial simulations passed (author-reported); six synthesis measurements recorded |
| Automated synthesis | Python function implemented; 104 eligible designs; validation pending |
| AI optimization | Planned |

### Initial synthesis benchmark

Saved Colab notebook outputs (Yosys 0.33, git sha1 2584903a060; Icarus Verilog 12.0) establish the following initial benchmarks:

| Design | Generic logical cells |
|---|---:|
| AND gate | 1 |
| XOR gate | 1 |
| Half adder | 2 |
| Full adder | 5 |
| Fixed unsigned 8-bit MAC, 32-bit accumulator | 543 |

The saved MAC simulation produced accumulated values 6, 14 and 19 for the dot product of [2, 4, 1] and [3, 2, 5]. Its synthesis log reports 32 synchronous-reset flip-flops and 511 combinational cells. These are generic logic counts, not measured silicon area, power or timing. Saved outputs were reviewed, not independently rerun.

### Parallel accelerator synthesis (2026-12-09)

Author-reported Colab measurements; current logs and tool version have not been independently reviewed.

| Input bits | Accumulator bits | PEs | Generic logical cells |
|---:|---:|---:|---:|
| 8 | 32 | 1 | 543 |
| 8 | 32 | 2 | 1086 |
| 8 | 32 | 4 | 2172 |
| 8 | 32 | 8 | 4344 |
| 4 | 32 | 4 | 852 |
| 16 | 32 | 4 | 7056 |

At 8-bit precision, the reported count scales as 543 × PE count across the tested configurations. For four PEs, reducing input precision from 8 to 4 bits reduces cell count by 60.77%; increasing to 16 bits raises it to 7,056. These are generic logic counts, not physical PPA. The reported earlier 48 and 100 cell values were superseded by reruns. The 4-bit count was corrected from 842 to 852.

The author reported parameterized MAC outputs 12, 42, 42 (disabled), 48, 0 (reset), and parallel outputs 6, 8, 5, 6. The design-space grid has 120 combinations, of which 104 satisfy ACC_WIDTH >= 2 * DATA_WIDTH. This condition preserves one full product from zero, not arbitrary accumulation without overflow.

### Automated exploration

Run `python scripts/validate_synthesis.py` from the repository root with Python 3 and Yosys installed. It generates the design-space CSV, synthesizes the six reference configurations sequentially, counts cells from JSON netlists, and writes a validation CSV. It exits nonzero if any count differs. This repository adaptation has not been executed during this update. Batch synthesis of all 104 designs and ML training are pending.

### Repository structure

- [rtl/](rtl/) — Verilog hardware modules
- [testbench/](testbench/) — self-checking simulation tests
- [results/](results/) — reported synthesis measurements
- [scripts/](scripts/) — design-space generation and automated reference validation
- [docs/progress.md](docs/progress.md) — research log and limitations

### Reproduce the experiments

From the repository root with Icarus Verilog and Yosys installed:

```bash
for tb in arithmetic mac_unit param_mac accelerator; do
  iverilog -g2012 -s "${tb}_tb" -o /tmp/semiconductor_sim rtl/*.v "testbench/${tb}_tb.v" && vvp /tmp/semiconductor_sim || exit 1
done
yosys -p "read_verilog rtl/mac_unit.v; synth -top mac_unit; stat"
yosys -p "read_verilog rtl/param_mac.v rtl/mac_accelerator.v; synth -top mac_accelerator -flatten; stat"
```

The checked-in testbenches are reference implementations and have not yet been independently executed for this update. The parallel architecture exposes separate accumulators, not a reduced dot product. Machine learning, Bayesian optimization and physical PPA evaluation remain future work.

## Author

Aftab Asharaf Ambalaveettil

Research interests:
Applied AI, semiconductor design automation,
embedded systems, robotics, and digital twins.

## License

MIT License
