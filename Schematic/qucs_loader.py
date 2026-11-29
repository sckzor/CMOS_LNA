import re
import sys
from pathlib import Path
import numpy as np
import matplotlib.pyplot as plt

def load_qucss_dataset(filepath: Path) -> dict[str, np.ndarray]:
    """Parse a Qucs-S .dat.ngspice (or .dat.xyce) file into a dict of NumPy arrays."""
    data = {}
    current_var = None
    values = []

    with open(filepath, "r", encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue

            # Start of an <indep name ...> or <dep name ...> block
            start = re.match(r"^<(?:indep|dep)\s+([^\s>]+)", line)
            if start:
                current_var = start.group(1)
                values = []
                continue

            # End of block
            if line.startswith("</indep>") or line.startswith("</dep>"):
                if current_var is not None:
                    data[current_var] = np.array(values)
                    current_var = None
                continue

            # Parse data points (handles both real and Qucs complex format like 1.2e-1-j3.4e-2)
            if current_var is not None:
                if "j" in line:
                    val = complex(line.replace("+j", "+").replace("-j", "-") + "j")
                else:
                    val = float(line)
                values.append(val)

    return data
