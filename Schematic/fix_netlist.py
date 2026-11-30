import argparse
import re
import sys
from pathlib import Path


def process_netlist(input_path: Path, output_path: Path, new_name: str) -> None:
    subckt_pattern = re.compile(r"^(\s*\.subckt\s+)(\S+)(.*)$", re.IGNORECASE)
    ends_pattern = re.compile(r"^(\s*\.ends)(?:\s+\S+)?(.*)$", re.IGNORECASE)

    output_lines: list[str] = []
    subckt_found = False
    ends_found = False

    with input_path.open("r", encoding="utf-8") as infile:
        for line in infile:
            if not subckt_found:
                match = subckt_pattern.match(line)
                if match:
                    line = f"{match.group(1)}{new_name}{match.group(3)}\n"
                    subckt_found = True

            if subckt_found:
                ends_match = ends_pattern.match(line)
                if ends_match:
                    # Keep .ENDS (and update name if one was present)
                    output_lines.append(f"{ends_match.group(1)}\n")
                    ends_found = True
                    break

            output_lines.append(line)

    if not subckt_found:
        sys.exit(f"Error: No .SUBCKT directive found in '{input_path}'.")
    if not ends_found:
        sys.exit(f"Error: No .ENDS directive found in '{input_path}'.")

    with output_path.open("w", encoding="utf-8") as outfile:
        outfile.writelines(output_lines)


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Rename a SPICE .SUBCKT and strip everything after its .ENDS directive."
    )
    parser.add_argument(
        "-i", "--input", required=True, type=Path, help="Input SPICE netlist file"
    )
    parser.add_argument(
        "-o", "--output", required=True, type=Path, help="Output SPICE netlist file"
    )
    parser.add_argument(
        "-n", "--name", required=True, help="New name for the subcircuit"
    )

    args = parser.parse_args()
    process_netlist(args.input, args.output, args.name)


if __name__ == "__main__":
    main()
