import sys
from pathlib import Path
import numpy as np
import matplotlib.pyplot as plt

schematic_dir = Path(__file__).resolve().parents[2]
sys.path.append(str(schematic_dir))

from qucs_loader import *


def find_freq_key(dataset):
    for key in dataset:
        if "frequency" in key.lower() or key.lower().endswith("freq"):
            return key
    raise KeyError("No frequency vector found in dataset.")


def find_nf_key(dataset):
    for candidate in ("ac.nf", "nf"):
        if candidate in dataset:
            return candidate
    for key in dataset:
        if key.lower().endswith(".nf") or key.lower() == "nf":
            return key
    raise KeyError("No 'nf' vector found in dataset.")


data_dir = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(".")
dat_files = sorted(data_dir.glob("*.dat.ngspice"))

if not dat_files:
    sys.exit(f"No .dat.ngspice files found in {data_dir.resolve()}")

fig, ax = plt.subplots(figsize=(9, 5.5))
plotted_any = False

for dat_file in dat_files:
    dataset = load_qucss_dataset(dat_file)
    freq_key = find_freq_key(dataset)
    nf_key = find_nf_key(dataset)

    freq = np.real(np.asarray(dataset[freq_key], dtype=float))
    nf_val = np.real(np.asarray(dataset[nf_key]))

    valid = np.isfinite(freq) & np.isfinite(nf_val)
    if not np.any(valid):
        print(f"Warning: {nf_key} in {dat_file.name} has no finite values.")
        continue

    freq_ghz = freq[valid] / 1e9
    nf_db = nf_val[valid]

    clean_stem = dat_file.name.removesuffix(".dat.ngspice")
    label = clean_stem.rsplit("_", 1)[-1] if "_" in clean_stem else clean_stem

    line, = ax.plot(freq_ghz, nf_db, linewidth=1.8, label=label)
    ax.plot(freq_ghz[0], nf_db[0], "o", color=line.get_color(), markersize=4)
    plotted_any = True

if not plotted_any:
    sys.exit("No valid noise figure data found across input files.")

#ax.set_title("Noise Figure vs. Frequency", fontsize=13, fontweight="bold", pad=10)
ax.set_xlabel("Frequency (GHz)", fontsize=11)
ax.set_ylabel("Noise Figure (dB)", fontsize=11)
ax.set_ylim(0, 20)
ax.grid(True, linestyle="--", alpha=0.5)
ax.legend(loc="best", fontsize=9)

fig.tight_layout()

out_path = (data_dir / "noise_figure_corners.svg").resolve()
fig.savefig(out_path, dpi=300, bbox_inches="tight", pad_inches=0.2, facecolor="white")
print("Saved to:", out_path)

# plt.show()
