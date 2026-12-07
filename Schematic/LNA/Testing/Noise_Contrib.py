import sys
from pathlib import Path
import numpy as np

schematic_dir = Path(__file__).resolve().parents[2]
sys.path.append(str(schematic_dir))
from qucs_loader import *

dat_file = Path(sys.argv[1])  # pass your noise .dat.ngspice file
dataset = load_qucss_dataset(dat_file)

# Pick the frequency index closest to 2.5 GHz
freq_key = next(k for k in dataset if "frequency" in k)
freq = np.real(dataset[freq_key])
idx = int(np.argmin(np.abs(freq - 1.2e9)))
print(f"Noise breakdown at {freq[idx]/1e9:.2f} GHz:\n")

total_key = next(k for k in dataset if k.endswith("onoise_spectrum"))
total_psd = np.abs(dataset[total_key][idx]) ** 2

contributors = []
for k, v in dataset.items():
    if "onoise." in k and len(v) > idx:
        # Per-device vectors are V/sqrt(Hz) or V^2/Hz depending on build;
        # square to compare power contribution consistently
        val = float(np.abs(v[idx]))
        contributors.append((val ** 2, k))

contributors.sort(reverse=True)
for psd, name in contributors[:10]:
    pct = 100.0 * psd / total_psd if total_psd > 0 else 0.0
    print(f"{pct:6.2f}%  |  {name}")
