import sys
from pathlib import Path
from typing import Tuple
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.gridspec import GridSpec

schematic_dir = Path(__file__).resolve().parents[2]
sys.path.append(str(schematic_dir))

from qucs_loader import load_qucss_dataset

# Two-tone frequencies (Hz)
F1_HZ = 1.70e9
F2_HZ = 1.75e9
F_IM3_LOW_HZ = 2 * F1_HZ - F2_HZ   # 1.65 GHz
F_IM3_HIGH_HZ = 2 * F2_HZ - F1_HZ  # 1.80 GHz
TONE_SEARCH_BW_HZ = 5e6            # +/- bin search window around each tone

# Zoom window for plots (Hz)
ZOOM_MIN_HZ = 1.60e9
ZOOM_MAX_HZ = 1.85e9

Z0_OHM = 50.0
OUT_ALREADY_DBM = False  # Set True if ac.out_p* is already in dBm


def extract_label(file_path: Path) -> str:
    clean_stem = file_path.name.removesuffix(".dat.ngspice")
    return clean_stem.rsplit("_", 1)[-1] if "_" in clean_stem else clean_stem


def to_voltage(values: np.ndarray) -> np.ndarray:
    return np.abs(np.asarray(values)).astype(float)


def v_to_dbm(v_mag: np.ndarray, z0: float = Z0_OHM) -> np.ndarray:
    power_w = (v_mag ** 2) / (2.0 * z0)
    return 10.0 * np.log10(np.maximum(power_w, 1e-30) / 1e-3)


def out_to_dbm(values: np.ndarray, already_dbm: bool = OUT_ALREADY_DBM, z0: float = Z0_OHM) -> np.ndarray:
    mag = np.abs(np.asarray(values)).astype(float)
    if already_dbm:
        return mag
    return v_to_dbm(mag, z0=z0)


def extract_tone_dbm(
    freq: np.ndarray,
    spectrum_dbm: np.ndarray,
    target_hz: float,
    search_bw_hz: float = TONE_SEARCH_BW_HZ,
) -> float:
    mask = np.abs(freq - target_hz) <= search_bw_hz
    if np.any(mask):
        return float(np.max(spectrum_dbm[mask]))
    idx = int(np.argmin(np.abs(freq - target_hz)))
    return float(spectrum_dbm[idx])


def extract_two_tone_metrics(
    freq: np.ndarray,
    in_dbm: np.ndarray,
    out_dbm: np.ndarray,
) -> Tuple[float, float, float]:
    """Returns (pin_tone, pout_fund, pout_im3) in dBm, averaged across both tones."""
    pin_f1 = extract_tone_dbm(freq, in_dbm, F1_HZ)
    pin_f2 = extract_tone_dbm(freq, in_dbm, F2_HZ)
    pin_avg = 0.5 * (pin_f1 + pin_f2)

    pout_f1 = extract_tone_dbm(freq, out_dbm, F1_HZ)
    pout_f2 = extract_tone_dbm(freq, out_dbm, F2_HZ)
    pout_fund = 0.5 * (pout_f1 + pout_f2)

    pout_im3_low = extract_tone_dbm(freq, out_dbm, F_IM3_LOW_HZ)
    pout_im3_high = extract_tone_dbm(freq, out_dbm, F_IM3_HIGH_HZ)
    pout_im3 = 0.5 * (pout_im3_low + pout_im3_high)

    return pin_avg, pout_fund, pout_im3


def calculate_ip3(
    pin: np.ndarray,
    pfund: np.ndarray,
    pim3: np.ndarray,
) -> Tuple[float, float, float, float]:
    """Computes IIP3, OIP3, Gain, and IM3 (dBc) at lowest input power."""
    order = np.argsort(pin)
    pin_s = pin[order]
    pfund_s = pfund[order]
    pim3_s = pim3[order]

    gain = float(np.mean(pfund_s - pin_s))
    oip3 = float(np.mean(pfund_s + 0.5 * (pfund_s - pim3_s)))
    iip3 = oip3 - gain
    im3_dbc = float(pim3_s[0] - pfund_s[0])

    return iip3, oip3, gain, im3_dbc


def render_summary_table(ax: plt.Axes, rows: list[list[str]]) -> None:
    ax.axis("tight")
    ax.axis("off")
    ax.set_title("Two-Tone Linearity Summary", pad=14, fontsize=13, fontweight="bold")

    cols = ["Corner", "IIP3 (dBm)", "OIP3 (dBm)", "Gain (dB)", "IM3 @ P1 (dBc)"]
    table = ax.table(
        cellText=rows,
        colLabels=cols,
        loc="center",
        cellLoc="center",
    )

    table.auto_set_font_size(False)
    table.set_fontsize(11)
    table.auto_set_column_width(col=list(range(len(cols))))
    table.scale(1.2, 1.85)

    for (row_idx, _), cell in table.get_celld().items():
        if row_idx == 0:
            cell.set_facecolor("#2b6cb0")
            cell.set_text_props(weight="bold", color="white")

    ax.text(
        0.5,
        0.02,
        "Note: Tones at 1.70 GHz & 1.75 GHz (IM3 at 1.65 GHz & 1.80 GHz)",
        ha="center",
        va="bottom",
        fontsize=10,
        style="italic",
        transform=ax.transAxes,
    )
    
    
data_dir = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(".")
dat_files = sorted(data_dir.glob("*.dat.ngspice"))

if not dat_files:
    sys.exit(f"No .dat.ngspice files found in {data_dir.resolve()}")

fig = plt.figure(figsize=(16, 9))
gs = GridSpec(nrows=2, ncols=3, width_ratios=[1.2, 1.2, 1.3], figure=fig)

# (dataset_key, title, ylabel, is_input, axis)
plot_specs = [
    ("ac.in_p1", "Input P1", "Voltage (V)", True, fig.add_subplot(gs[0, 0])),
    ("ac.out_p1", "Output P1", "Power (dBm)", False, fig.add_subplot(gs[0, 1])),
    ("ac.in_p2", "Input P2", "Voltage (V)", True, fig.add_subplot(gs[1, 0])),
    ("ac.out_p2", "Output P2", "Power (dBm)", False, fig.add_subplot(gs[1, 1])),
]
ax_table = fig.add_subplot(gs[:, 2])

summary_rows: list[list[str]] = []

for dat_file in dat_files:
    dataset = load_qucss_dataset(dat_file)
    label = extract_label(dat_file)

    freq = np.asarray(dataset["frequency"].real, dtype=float)
    zoom_mask = (freq >= ZOOM_MIN_HZ) & (freq <= ZOOM_MAX_HZ)

    if not np.any(zoom_mask):
        zoom_mask = np.ones_like(freq, dtype=bool)
    freq_zoom_ghz = freq[zoom_mask] / 1e9

    in_v = {
        "ac.in_p1": to_voltage(dataset["ac.in_p1"]),
        "ac.in_p2": to_voltage(dataset["ac.in_p2"]),
    }
    out_dbm = {
        "ac.out_p1": out_to_dbm(dataset["ac.out_p1"]),
        "ac.out_p2": out_to_dbm(dataset["ac.out_p2"]),
    }

    for key, _, _, is_input, ax in plot_specs:
        spec = in_v[key] if is_input else out_dbm[key]
        ax.plot(freq_zoom_ghz, spec[zoom_mask], linewidth=1.4, label=label)

    pin_list, pfund_list, pim3_list = [], [], []
    for idx in (1, 2):
        pin_val, pfund_val, pim3_val = extract_two_tone_metrics(
            freq,
            v_to_dbm(in_v[f"ac.in_p{idx}"]),
            out_dbm[f"ac.out_p{idx}"],
        )
        pin_list.append(pin_val)
        pfund_list.append(pfund_val)
        pim3_list.append(pim3_val)

    iip3, oip3, gain, im3_dbc = calculate_ip3(
        np.array(pin_list, dtype=float),
        np.array(pfund_list, dtype=float),
        np.array(pim3_list, dtype=float),
    )

    summary_rows.append([
        label,
        f"{iip3:.2f}",
        f"{oip3:.2f}",
        f"{gain:.2f}",
        f"{im3_dbc:.2f}",
    ])

for _, title, ylabel, _, ax in plot_specs:
    for f_mark in (F_IM3_LOW_HZ, F1_HZ, F2_HZ, F_IM3_HIGH_HZ):
        ax.axvline(f_mark / 1e9, color="gray", linestyle=":", linewidth=0.9, alpha=0.5)

    ax.set_xlim(ZOOM_MIN_HZ / 1e9, ZOOM_MAX_HZ / 1e9)
    ax.grid(True, which="both", linestyle="--", alpha=0.5)
    ax.set_xlabel("Frequency (GHz)")
    ax.set_ylabel(ylabel)
    ax.set_title(title)
    ax.legend(fontsize=7, loc="upper right")

render_summary_table(ax_table, summary_rows)

fig.tight_layout()
fig.savefig(data_dir / "linearity_corners.svg")

print(
    f"{dat_file.name}: total={len(freq)}, "
    f"range=({freq.min()/1e9:.4f}..{freq.max()/1e9:.4f} GHz), "
    f"in_zoom={np.count_nonzero(zoom_mask)}, "
    f"zoom_pts_ghz={freq[zoom_mask]/1e9}"
)
