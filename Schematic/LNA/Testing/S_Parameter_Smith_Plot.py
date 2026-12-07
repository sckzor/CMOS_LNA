import sys
from pathlib import Path
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.patches import Circle
from matplotlib.ticker import FuncFormatter

schematic_dir = Path(__file__).resolve().parents[2]
sys.path.append(str(schematic_dir))

from qucs_loader import *


def draw_smith_chart(ax, r_vals=(0.2, 0.5, 1, 2, 5), x_vals=(0.2, 0.5, 1, 2, 5)):
    """Draw a normalized Smith chart grid on a Cartesian Matplotlib Axes."""
    circle_kw = dict(facecolor="none", edgecolor="gray", linewidth=0.7, linestyle="-", alpha=0.5, zorder=0)

    unit_circle = Circle((0, 0), 1.0, facecolor="none", edgecolor="black", linewidth=1.2, zorder=1)
    ax.add_patch(unit_circle)
    clip_patch = Circle((0, 0), 1.0, transform=ax.transData)

    ax.plot([-1, 1], [0, 0], color="gray", linewidth=0.7, alpha=0.5, zorder=0)

    for r in r_vals:
        center_x = r / (r + 1.0)
        radius = 1.0 / (r + 1.0)
        ax.add_patch(Circle((center_x, 0), radius, **circle_kw))
        x_label = (r - 1.0) / (r + 1.0)
        ax.text(x_label, 0.02, f"{r:g}", fontsize=7, color="dimgray", ha="center", va="bottom")

    for x in x_vals:
        for sign in (1, -1):
            xs = sign * x
            radius = 1.0 / abs(xs)
            arc = Circle((1.0, 1.0 / xs), radius, **circle_kw)
            arc.set_clip_path(clip_patch)
            ax.add_patch(arc)

            gamma = (1j * xs - 1.0) / (1j * xs + 1.0)
            ax.text(
                gamma.real * 1.08,
                gamma.imag * 1.08,
                f"{'+' if sign > 0 else '-'}j{x:g}",
                fontsize=7,
                color="dimgray",
                ha="center",
                va="center",
            )

    ax.set_aspect("equal", adjustable="box")
    ax.axis("off")


data_dir = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(".")
dat_files = sorted(data_dir.glob("*.dat.ngspice"))

if not dat_files:
    sys.exit(f"No .dat.ngspice files found in {data_dir.resolve()}")

fig = plt.figure(figsize=(12, 11))
s_params = [
    ("ac.s_1_1", "S11", fig.add_subplot(2, 2, 1), "smith"),
    ("ac.s_2_1", "S21", fig.add_subplot(2, 2, 2, projection="polar"), "polar"),
    ("ac.s_1_2", "S12", fig.add_subplot(2, 2, 3, projection="polar"), "polar"),
    ("ac.s_2_2", "S22", fig.add_subplot(2, 2, 4), "smith"),
]

max_mags = {var_name: 0.0 for var_name, _, _, _ in s_params}
db_bounds = {var_name: [np.inf, -np.inf] for var_name, _, _, _ in s_params}

for dat_file in dat_files:
    dataset = load_qucss_dataset(dat_file)
    clean_stem = dat_file.name.removesuffix(".dat.ngspice")
    label = clean_stem.rsplit("_", 1)[-1] if "_" in clean_stem else clean_stem

    for var_name, title, ax, chart_type in s_params:
        s_val = np.asarray(dataset[var_name])
        valid = np.isfinite(s_val)
        if not np.any(valid):
            print(f"Warning: {title} ({var_name}) in {dat_file.name} has no finite values.")
            continue

        s_valid = s_val[valid]
        mags = np.abs(s_valid)
        max_mags[var_name] = max(max_mags[var_name], float(np.max(mags)))

        if chart_type == "smith":
            line, = ax.plot(s_valid.real, s_valid.imag, linewidth=1.8, label=label, zorder=3)
            ax.plot(s_valid.real[0], s_valid.imag[0], "o", color=line.get_color(), markersize=4, zorder=4)
        else:
            angles = np.angle(s_valid)
            mag_db = 20.0 * np.log10(np.maximum(mags, 1e-15))
            db_bounds[var_name][0] = min(db_bounds[var_name][0], float(np.min(mag_db)))
            db_bounds[var_name][1] = max(db_bounds[var_name][1], float(np.max(mag_db)))

            line, = ax.plot(angles, mag_db, linewidth=1.8, label=label, zorder=3)
            ax.plot(angles[0], mag_db[0], "o", color=line.get_color(), markersize=4, zorder=4)

for var_name, title, ax, chart_type in s_params:
    if chart_type == "smith":
        draw_smith_chart(ax)
        lim = max(1.18, max_mags[var_name] * 1.1)
        ax.set_xlim(-lim, lim)
        ax.set_ylim(-lim, lim)
        ax.set_title(title, pad=12, fontsize=13, fontweight="bold")
        ax.legend(loc="upper right", fontsize=8)
    else:
        min_db, max_db = db_bounds[var_name]
        if np.isfinite(min_db) and np.isfinite(max_db):
            r_max = np.ceil((max_db + 1.0) / 10.0) * 10.0
            r_min = max(np.floor(min_db / 10.0) * 10.0, r_max - 60.0)
            if r_min >= r_max:
                r_min = r_max - 20.0
            ax.set_ylim(r_min, r_max)

        ax.yaxis.set_major_formatter(FuncFormatter(lambda x, _: f"{x:.0f} dB"))
        ax.set_rlabel_position(22.5)
        ax.grid(True, linestyle="-", alpha=0.5)
        ax.set_title(title, pad=22, fontsize=13, fontweight="bold")
        ax.legend(loc="upper right", bbox_to_anchor=(1.22, 1.12), fontsize=8)

fig.subplots_adjust(left=0.06, right=0.92, bottom=0.06, top=0.92, hspace=0.35, wspace=0.28)

out_path = (data_dir / "s_parameters_smith.svg").resolve()
fig.savefig(out_path, dpi=300, bbox_inches="tight", pad_inches=0.3, facecolor="white")
print("Saved to:", out_path)

# plt.show()
