import sys
from pathlib import Path
import numpy as np
import matplotlib.pyplot as plt

schematic_dir = Path(__file__).resolve().parents[2]
sys.path.append(str(schematic_dir))

from qucs_loader import *


data_dir = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(".")
dat_files = sorted(data_dir.glob("*.dat.ngspice"))

if not dat_files:
    sys.exit(f"No .dat.ngspice files found in {data_dir.resolve()}")


fig, axes = plt.subplots(nrows=1, ncols=2, figsize=(10, 6))
metrics = [
    ("ac.min_rollett", "Minimum Rollett Stability", axes[0]),
    ("ac.max_gain", "Maximum Gain", axes[1]),
]


for dat_file in dat_files:
    dataset = load_qucss_dataset(dat_file)
    print("File name:", dat_file)
    print("Available variables:", list(dataset.keys()))

    clean_stem = dat_file.name.removesuffix(".dat.ngspice")
    label = clean_stem.rsplit("_", 1)[-1] if "_" in clean_stem else clean_stem

    temp = dataset["sp1.v2"].real

    metrics[0][2].semilogy(temp, dataset[metrics[0][0]], linewidth=1.8, label=label)
    metrics[1][2].plot(temp, dataset[metrics[1][0]], linewidth=1.8, label=label)

for _, title, ax in metrics:
    ax.grid(True, which="both", linestyle="--", alpha=0.5)
    ax.set_xlabel("Supply Voltage (V)")
    ax.set_title(title)
    ax.legend()

metrics[0][2].set_ylabel("Magnitude (unitless)")
metrics[1][2].set_ylabel("Magnitude (dB)")

fig.tight_layout()
fig.set_size_inches(14, 8.5)
fig.savefig(data_dir / "supply_corners.svg")

#plt.show()
