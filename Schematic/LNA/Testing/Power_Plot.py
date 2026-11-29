import sys
from pathlib import Path
import numpy as np
import matplotlib.pyplot as plt

schematic_dir = Path(__file__).resolve().parents[2]
sys.path.append(str(schematic_dir))

from qucs_loader import *

vol = 3.3

data_dir = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(".")
dat_files = sorted(data_dir.glob("*.dat.ngspice"))

if not dat_files:
    sys.exit(f"No .dat.ngspice files found in {data_dir.resolve()}")



cols = ["Corner", "Maximum Current (mA)", "Minimum Current (mA)", "Average Current (mA)", "Maximum Power (mW)", "Minimum Power (mW)", "Average Power (mW)"]
rows = []

for dat_file in dat_files:
    dataset = load_qucss_dataset(dat_file)
    print("File name:", dat_file)
    print("Available variables:", list(dataset.keys()))

    clean_stem = dat_file.name.removesuffix(".dat.ngspice")
    label = clean_stem.rsplit("_", 1)[-1] if "_" in clean_stem else clean_stem

    curr = abs(dataset["tran.i(pr1)"])
    max_curr = max(curr) * 1000
    min_curr = min(curr) * 1000
    avg_curr = abs(dataset["tran.avg_curr"])[0]

    rows.append([
        label,
        round(max_curr, 2), round(min_curr, 2), round(avg_curr, 2), 
        round(max_curr * vol, 2), round(min_curr * vol, 2), round(avg_curr * vol, 2)
    ])


fig, ax = plt.subplots(figsize=(6, 2.5))
ax.axis('tight')
ax.axis('off')


table = ax.table(
    cellText=rows,
    colLabels=cols,
    loc='center',
    cellLoc='center',
)

for (row_idx, _), cell in table.get_celld().items():
    if row_idx == 0:
        cell.set_facecolor("#2b6cb0")
        cell.set_text_props(weight="bold", color="white")


table.auto_set_font_size(False)
table.set_fontsize(10)


fig.tight_layout()
fig.set_size_inches(14, 8.5)
fig.savefig(data_dir / "power_corners.svg")

#plt.show()
