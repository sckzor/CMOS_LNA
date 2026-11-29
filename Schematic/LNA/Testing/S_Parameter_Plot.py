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


fig, axes = plt.subplots(nrows=2, ncols=3, figsize=(10, 6))
s_params = [
    ("ac.s_1_1", "S11", axes[0][0]),
    ("ac.s_1_2", "S12", axes[1][0]),
    ("ac.s_2_1", "S21", axes[0][1]),
    ("ac.s_2_2", "S22", axes[1][1])
]

stab = [
    ("ac.rollett", "Rollett Stability", axes[0][2]),
    ("ac.mu", "Mu Stability", axes[1][2])
]


for dat_file in dat_files:
    dataset = load_qucss_dataset(dat_file)
    print("File name:", dat_file)
    print("Available variables:", list(dataset.keys()))

    clean_stem = dat_file.name.removesuffix(".dat.ngspice")
    label = clean_stem.rsplit("_", 1)[-1] if "_" in clean_stem else clean_stem

    freq_ghz = dataset["frequency"].real / 1e9

    for var_name, _, ax in s_params:
        mag_db = 20 * np.log10(np.abs(dataset[var_name]))
        ax.plot(freq_ghz, mag_db, linewidth=1.8, label=label)
        
    for var_name, _, ax in stab:
        ax.semilogy(freq_ghz, dataset[var_name], linewidth=1.8, label=label)

#stab[0][2].set_ylim(0, 1e3)

for _, title, ax in s_params:
    ax.grid(True, which="both", linestyle="--", alpha=0.5)
    ax.set_xlabel("Frequency (GHz)")
    ax.set_ylabel("Magnitude (dB)")
    ax.set_title(title)
    ax.legend()

for _, title, ax in stab:
    ax.grid(True, which="both", linestyle="--", alpha=0.2)
    ax.set_xlabel("Frequency (GHz)")
    ax.set_ylabel("Magnitude (unitless)")
    ax.set_title(title)
    ax.legend()



fig.tight_layout()
fig.set_size_inches(14, 8.5)
fig.savefig(data_dir / "s_parameters_corners.svg", dpi=300)

#plt.show()
