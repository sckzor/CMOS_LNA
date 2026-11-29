import argparse
import re
import subprocess
import sys
from pathlib import Path

CORNERS = ["typical", "ff", "ss", "sf", "fs"]


CORNER_PATTERN = r"(?:typical|ff|ss|sf|fs)"
def generate_corner_schematic(lines: list[str], corner: str, stem: str) -> list[str]:
    """Return schematic lines updated for the given process corner."""
    passive_corner = "typical" if corner in ("sf", "fs") else corner
    out_lines = []

    for line in lines:
        stripped = line.lstrip()

        if stripped.lower().startswith("<spicelib"):
            # 1. Standalone MOSFET library section: "typical", "ff", "ss", etc.
            line = re.sub(
                rf'"{CORNER_PATTERN}"',
                f'"{corner}"',
                line,
                flags=re.IGNORECASE,
            )
            
            # 2. Prefixed device sections: "bjt_typical", "res_ff", "mimcap_ss", etc.
            line = re.sub(
                rf'_{CORNER_PATTERN}"',
                f'_{passive_corner}"',
                line,
                flags=re.IGNORECASE,
            )

        elif stripped.startswith("<DataSet="):
            line = re.sub(r"<DataSet=.*?>", f"<DataSet={stem}_{corner}.dat>", line)
        elif stripped.startswith("<DataDisplay="):
            line = re.sub(
                r"<DataDisplay=.*?>", f"<DataDisplay={stem}_{corner}.dpl>", line
            )

        out_lines.append(line)
    return out_lines

def run_qucs_s(sch_path: Path, dat_path: Path, qucs_dir: Path, qucs_bin: str = "qucs-s") -> bool:
    """Invoke Qucs-S in CLI batch mode to simulate a schematic."""
    out_file = dat_path.with_suffix(".dat.ngspice")
    cmd = [qucs_bin, "-n", "-i", str(sch_path), "-o", str(out_file), "--ngspice", "--run"]
    print(f"Running: {' '.join(cmd)}")
    result = subprocess.run(cmd, cwd=qucs_dir, capture_output=True, text=True)

    if result.returncode != 0:
        print(f"  [ERROR] {sch_path.name} failed (exit code {result.returncode})")
        if result.stderr.strip():
            print(result.stderr.strip())
        return False

    print(f"  [OK] Output saved to {out_file}")
    return True


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Generate and simulate Qucs-S process corner schematics."
    )
    parser.add_argument(
        "nominal_file",
        type=Path,
        help="Path to the nominal Qucs-S .sch file containing 'typical' SpiceLib entries.",
    )
    parser.add_argument(
        "-o",
        "--out-dir",
        type=Path,
        default=None,
        help="Output folder for corner schematics and results (default: <nominal_stem>_corners).",
    )
    parser.add_argument(
        "--qucs-bin",
        default="qucs-s",
        help="Path or name of the Qucs-S executable (default: qucs-s).",
    )
    
    parser.add_argument(
        "-d",
        "--qucs-dir",
        type=Path,
        default=None,
        help="Path to the directory to run QUCS-S from (default: ./)",
    )
    
    args = parser.parse_args()

    nominal_path: Path = args.nominal_file.resolve()
    if not nominal_path.is_file():
        sys.exit(f"File not found: {nominal_path}")
    
    qucs_dir: Path = args.qucs_dir.resolve()
    if not qucs_dir.is_dir():
        sys.exit(f"Path not found: {qucs_dir}")

    out_dir: Path = (
        args.out_dir.resolve()
        if args.out_dir
        else nominal_path.parent / f"{nominal_path.stem}_corners"
    )
    out_dir.mkdir(parents=True, exist_ok=True)
    out_dir.chmod(0o777)

    nominal_lines = nominal_path.read_text(encoding="utf-8").splitlines(keepends=True)

    generated: list[tuple[Path, Path]] = []
    for corner in CORNERS:
        corner_sch = out_dir / f"{nominal_path.stem}_{corner}{nominal_path.suffix}"
        corner_dat = out_dir / f"{nominal_path.stem}_{corner}.dat"

        updated_lines = generate_corner_schematic(
            nominal_lines, corner, nominal_path.stem
        )
        corner_sch.write_text("".join(updated_lines), encoding="utf-8")
        corner_sch.chmod(0o777)
        generated.append((corner_sch, corner_dat))
        print(f"Created: {corner_sch}")

    print("\nStarting Qucs-S simulations...")
    for sch_path, dat_path in generated:
        run_qucs_s(sch_path, dat_path, qucs_dir, qucs_bin=args.qucs_bin)


if __name__ == "__main__":
    main()
