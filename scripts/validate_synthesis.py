"""Generate the design grid and validate six author-reported reference counts."""
import csv
import itertools
import json
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RESULTS = ROOT / "results"
REFERENCES = ((8,32,1,543),(8,32,2,1086),(8,32,4,2172),(8,32,8,4344),(4,32,4,852),(16,32,4,7056))

def design_space():
    for dw, aw, pe in itertools.product(
        [4, 6, 8, 10, 12, 16], [16, 24, 32, 48, 64], [1, 2, 4, 8]
    ):
        yield dict(DATA_WIDTH=dw, ACC_WIDTH=aw, NUM_PE=pe,
                   PRODUCT_WIDTH=2 * dw, VALID=aw >= 2 * dw)

def synthesize_design(data_width, acc_width, num_pe):
    if any(type(v) is not int or v <= 0 for v in (data_width, acc_width, num_pe)):
        raise ValueError("Parameters must be positive integers")
    if acc_width < 2 * data_width:
        raise ValueError("Accumulator width is insufficient for one full product")
    with tempfile.TemporaryDirectory() as directory:
        netlist = Path(directory) / "design.json"
        command = (
            "read_verilog rtl/param_mac.v rtl/mac_accelerator.v; "
            f"chparam -set DATA_WIDTH {data_width} -set ACC_WIDTH {acc_width} "
            f"-set NUM_PE {num_pe} mac_accelerator; "
            "synth -top mac_accelerator -flatten; "
            f'write_json "{netlist.as_posix()}"'
        )
        subprocess.run(["yosys", "-Q", "-p", command], cwd=ROOT, check=True)
        cells = json.loads(netlist.read_text())["modules"]["mac_accelerator"]["cells"]
        return len(cells)

def save_csv(filename, rows):
    with (RESULTS / filename).open("w", newline="") as file:
        writer = csv.DictWriter(file, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)

def main():
    RESULTS.mkdir(exist_ok=True)
    designs = list(design_space())
    save_csv("design_space.csv", designs)
    print("Total:", len(designs), "Valid:", sum(r["VALID"] for r in designs))
    print(subprocess.check_output(["yosys", "-V"], text=True).strip())
    rows = []
    for dw, aw, pe, expected in REFERENCES:
        actual = synthesize_design(dw, aw, pe)
        row = dict(DATA_WIDTH=dw, ACC_WIDTH=aw, NUM_PE=pe,
                   REFERENCE_CELLS=expected, ACTUAL_CELLS=actual,
                   DIFFERENCE=actual-expected,
                   STATUS="PASS" if actual == expected else "MISMATCH")
        rows.append(row)
        print(row)
    save_csv("validation_results.csv", rows)
    passed = sum(row["STATUS"] == "PASS" for row in rows)
    print(f"Validation: {passed}/{len(rows)} passed")
    return 0 if passed == len(rows) else 1

if __name__ == "__main__":
    raise SystemExit(main())
