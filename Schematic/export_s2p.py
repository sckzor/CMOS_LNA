import argparse
from pathlib import Path
import pandas as pd

parser = argparse.ArgumentParser(description="Export simulation results to a Touchstone (.s2p) file.")
parser.add_argument("input_file", type=Path)
parser.add_argument("-o", "--output", type=Path, default=None)
parser.add_argument("--z0", type=float, default=50.0, help="Reference impedance in ohms (default: 50)")
args = parser.parse_args()

output_file = args.output if args.output else args.input_file.with_suffix(".s2p")

cols = [
    "freq",
    "s11_re", "s11_im",
    "s12_re", "s12_im",
    "s21_re", "s21_im",
    "s22_re", "s22_im",
]

df = pd.read_csv(
    args.input_file,
    sep=r"\s+",
    skiprows=1,
    names=cols,
    engine="python",
)

# Force all columns to numeric and drop non-numeric rows (e.g., repeated headers)
df = df.apply(pd.to_numeric, errors="coerce").dropna()

df = df.groupby("freq", as_index=False).mean().sort_values("freq")

# Touchstone .s2p requires S21 before S12
s2p_cols = [
    "freq",
    "s11_re", "s11_im",
    "s21_re", "s21_im",
    "s12_re", "s12_im",
    "s22_re", "s22_im",
]

with output_file.open("w", encoding="utf-8") as f:
    f.write(f"! Exported from {args.input_file.name}\n")
    f.write("! Freq(Hz)  ReS11  ImS11  ReS21  ImS21  ReS12  ImS12  ReS22  ImS22\n")
    f.write(f"# Hz S RI R {args.z0:g}\n")

    for row in df[s2p_cols].itertuples(index=False, name=None):
        line = " ".join(f"{val:.9e}" for val in row)
        f.write(f"{line}\n")
