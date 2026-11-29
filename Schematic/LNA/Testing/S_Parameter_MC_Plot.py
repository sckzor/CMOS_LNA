import argparse
from pathlib import Path
import matplotlib
matplotlib.use("Agg")
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt

parser = argparse.ArgumentParser()
parser.add_argument("input_file", type=Path)
parser.add_argument("-o", "--output", type=Path, default=None)
args = parser.parse_args()

output_file = args.output if args.output else args.input_file.with_suffix(".svg")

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

s_params = ["s11", "s12", "s21", "s22"]
for sp in s_params:
    cval = df[f"{sp}_re"].to_numpy() + 1j * df[f"{sp}_im"].to_numpy()
    df[f"{sp}_db"] = 20 * np.log10(np.clip(np.abs(cval), 1e-15, None))

fig, axes = plt.subplots(2, 2, figsize=(12, 8), sharex=True)
fig.suptitle("S-Parameter Distribution Over Frequency", fontsize=13)

for ax, sp in zip(axes.flat, s_params):
    stats = df.groupby("freq")[f"{sp}_db"].agg(["min", "max", "mean", "std"]).sort_index()
    freq_mhz = stats.index.to_numpy() / 1e6

    ax.plot(freq_mhz, stats["mean"], color="#e53e3e", linewidth=1.8, label="Mean")
    ax.plot(freq_mhz, stats["mean"] + stats["std"], color="#dd6b20", linestyle="--", linewidth=1.2, label="+1 SD")
    ax.plot(freq_mhz, stats["mean"] - stats["std"], color="#dd6b20", linestyle=":", linewidth=1.2, label="-1 SD")
    ax.plot(freq_mhz, stats["max"], color="#2b6cb0", linestyle="-.", linewidth=1.0, label="Max")
    ax.plot(freq_mhz, stats["min"], color="#38a169", linestyle="-.", linewidth=1.0, label="Min")

    ax.set_title(sp.upper())
    ax.set_xlabel("Frequency (MHz)")
    ax.set_ylabel("Magnitude (dB)")
    ax.legend(loc="best", fontsize=8)
    ax.grid(True, linestyle="--", alpha=0.35)

plt.tight_layout()
plt.savefig(output_file, format="svg")
