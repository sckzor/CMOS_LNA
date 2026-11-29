import sys
from pathlib import Path
from typing import Tuple
import numpy as np
import matplotlib.pyplot as plt
from scipy.optimize import curve_fit

schematic_dir = Path(__file__).resolve().parents[2]
sys.path.append(str(schematic_dir))

from qucs_loader import load_qucss_dataset


def extract_label(file_path: Path) -> str:
    clean_stem = file_path.name.removesuffix(".dat.ngspice")
    return clean_stem.rsplit("_", 1)[-1] if "_" in clean_stem else clean_stem


def exp_rolloff(power: np.ndarray, g0: float, p1db: float, b: float) -> np.ndarray:
    exponent = np.clip(b * (power - p1db), -50.0, 20.0)
    return g0 - np.exp(exponent)


def calculate_p1db(
    power_out: np.ndarray,
    gain: np.ndarray,
    max_compression_db: float = 5.0,
    dense_factor: int = 10,
    min_dense_points: int = 500,
) -> Tuple[float, float, float, np.ndarray, np.ndarray]:
    order = np.argsort(power_out)
    p_sorted = power_out[order]
    g_sorted = gain[order]

    small_signal_count = max(2, len(g_sorted) // 6)
    g0_init = float(np.median(g_sorted[:small_signal_count]))

    fit_mask = (g0_init - g_sorted) <= max_compression_db
    if np.count_nonzero(fit_mask) >= 4:
        p_fit = p_sorted[fit_mask]
        g_fit = g_sorted[fit_mask]
    else:
        p_fit = p_sorted
        g_fit = g_sorted

    compression_est = np.maximum(0.0, g0_init - g_fit)
    crossing = np.where(compression_est >= 1.0)[0]
    p1db_init = float(p_fit[crossing[0]]) if len(crossing) > 0 else float(p_fit[-1])

    sigma = 0.25 + 0.5 * np.abs(compression_est - 1.0)

    dense_count = max(min_dense_points, len(p_sorted) * dense_factor)
    p_dense = np.linspace(p_sorted[0], p_sorted[-1], dense_count)

    lower_bounds = [g0_init - 0.5, float(p_sorted[0]), 0.05]
    upper_bounds = [g0_init + 0.5, float(p_sorted[-1]) + 20.0, 5.0]

    try:
        params, _ = curve_fit(
            exp_rolloff,
            p_fit,
            g_fit,
            p0=(g0_init, p1db_init, 0.4),
            sigma=sigma,
            bounds=(lower_bounds, upper_bounds),
            maxfev=20000,
        )
    except RuntimeError:
        return np.nan, np.nan, np.nan, p_dense, np.full_like(p_dense, np.nan)

    g0, p1db, b = (float(val) for val in params)
    raw_fit = exp_rolloff(p_dense, g0, p1db, b)
    min_plot_gain = float(np.min(g_sorted)) - 1.0
    fit_curve = np.where(raw_fit >= min_plot_gain, raw_fit, np.nan)

    return p1db, g0 - 1.0, g0, p_dense, fit_curve


def render_summary_table(ax: plt.Axes, rows: list[list[str]]) -> None:
    ax.axis("tight")
    ax.axis("off")
    ax.set_title("P1dB Summary", pad=12, fontweight="bold")

    cols = ["Corner", "P1dB (dBm)", "Gain @ P1dB (dB)", "G0 Fit (dB)"]
    table = ax.table(
        cellText=rows,
        colLabels=cols,
        loc="center",
        cellLoc="center",
    )

    table.auto_set_font_size(False)
    table.set_fontsize(10)
    table.scale(1.15, 1.5)

    for (row_idx, _), cell in table.get_celld().items():
        if row_idx == 0:
            cell.set_facecolor("#2b6cb0")
            cell.set_text_props(weight="bold", color="white")

    ax.text(
        0.5,
        0.02,
        "Note: Measurements are at 1.7 GHz",
        ha="center",
        va="bottom",
        fontsize=9,
        style="italic",
        transform=ax.transAxes,
    )

data_dir = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(".")
dat_files = sorted(data_dir.glob("*.dat.ngspice"))

if not dat_files:
    sys.exit(f"No .dat.ngspice files found in {data_dir.resolve()}")

fig, (ax_plot, ax_table) = plt.subplots(
    nrows=1,
    ncols=2,
    figsize=(14, 8.5),
    gridspec_kw={"width_ratios": [2.0, 1.5]},
)

summary_rows: list[list[str]] = []

for dat_file in dat_files:
    dataset = load_qucss_dataset(dat_file)
    label = extract_label(dat_file)

    pow_out = np.asarray(dataset["ac.power_out"].real, dtype=float)
    gain = np.asarray(dataset["ac.gain"].real, dtype=float)

    order = np.argsort(pow_out)
    pow_sorted = pow_out[order]
    gain_sorted = gain[order]

    p1db, g1db, g0, p_dense, fit_curve = calculate_p1db(pow_sorted, gain_sorted)

    (line,) = ax_plot.plot(pow_sorted, gain_sorted, linewidth=1.8, label=label)
    color = line.get_color()

    ax_plot.plot(
        p_dense,
        fit_curve,
        linestyle="--",
        linewidth=1.1,
        alpha=0.7,
        color=color,
        label=f"{label} fit",
    )

    if not np.isnan(p1db):
        ax_plot.plot(p1db, g1db, marker="o", markersize=6, color=color)
        p1db_str = f"{p1db:.2f}"
        g1db_str = f"{g1db:.2f}"
        g0_str = f"{g0:.2f}"
    else:
        p1db_str = "N/A"
        g1db_str = "N/A"
        g0_str = "N/A"

    summary_rows.append([label, p1db_str, g1db_str, g0_str])

ax_plot.grid(True, which="both", linestyle="--", alpha=0.5)
ax_plot.set_xlabel("Power Output (dBm)")
ax_plot.set_ylabel("Gain (dB)")
ax_plot.set_title("Gain Compression")
ax_plot.legend(fontsize=8)

render_summary_table(ax_table, summary_rows)

fig.tight_layout()
fig.savefig(data_dir / "compression_corners.svg")
