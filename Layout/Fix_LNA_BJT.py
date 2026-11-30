#!/usr/bin/env python3
import argparse
from collections import defaultdict, deque
from pathlib import Path


def matches_net(node: str, target_net: str) -> bool:
    """Match an exact net name or its extracted parasitic sub-nodes (e.g., GND, GND.n33)."""
    return node == target_net or node.startswith(f"{target_net}.")


def get_subckt_ports(lines: list[str]) -> set[str]:
    """Extract port names from .subckt (including '+' continuation lines)."""
    ports: set[str] = set()
    in_subckt = False

    for line in lines:
        stripped = line.strip()
        if not stripped or stripped.startswith("*"):
            continue
        if stripped.lower().startswith(".subckt"):
            tokens = stripped.split()
            ports.update(tokens[2:])  # skip '.subckt' and cell name
            in_subckt = True
        elif in_subckt and stripped.startswith("+"):
            ports.update(stripped[1:].split())
        elif in_subckt:
            in_subckt = False

    return ports


def clean_netlist(
    input_path: Path,
    output_path: Path,
    net_a: str = "GainStage2",
    net_b: str = "GND",
    comment_out: bool = False,
) -> tuple[list[tuple[int, str]], list[tuple[int, str]]]:
    lines = input_path.read_text(encoding="utf-8").splitlines(keepends=True)
    ports = get_subckt_ports(lines)

    removed_shorts: list[tuple[int, str]] = []
    short_line_indices: set[int] = set()

    # Track resistor graph and anchor nodes (nodes touched by ports or non-R elements)
    resistor_lines: dict[int, tuple[str, str]] = {}
    adj: dict[str, set[str]] = defaultdict(set)
    anchor_nodes: set[str] = set(ports)

    for idx, line in enumerate(lines):
        stripped = line.strip()
        if not stripped or stripped.startswith(("*", ".", "+", "-")):
            continue

        tokens = stripped.split()
        prefix = stripped[0].upper()

        if prefix == "R" and len(tokens) >= 4:
            n1, n2 = tokens[1], tokens[2]
            is_short = (
                matches_net(n1, net_a) and matches_net(n2, net_b)
            ) or (
                matches_net(n1, net_b) and matches_net(n2, net_a)
            )

            if is_short:
                short_line_indices.add(idx)
                removed_shorts.append((idx + 1, stripped))
            else:
                resistor_lines[idx] = (n1, n2)
                adj[n1].add(n2)
                adj[n2].add(n1)
        elif prefix == "C" and len(tokens) >= 4:
            anchor_nodes.update((tokens[1], tokens[2]))
        elif prefix == "X" and len(tokens) >= 3:
            # All tokens before the model/subckt name and key=val params are nodes
            for tok in tokens[1:]:
                if "=" in tok:
                    break
                anchor_nodes.add(tok)

    # BFS from all anchor nodes through remaining resistors
    reachable: set[str] = set(anchor_nodes)
    queue = deque(anchor_nodes)
    while queue:
        curr = queue.popleft()
        for nxt in adj.get(curr, ()):
            if nxt not in reachable:
                reachable.add(nxt)
                queue.append(nxt)

    # Any resistor whose endpoints are unreachable is part of a floating island
    floating_line_indices: set[int] = set()
    removed_floating: list[tuple[int, str]] = []
    for idx, (n1, n2) in resistor_lines.items():
        if n1 not in reachable or n2 not in reachable:
            floating_line_indices.add(idx)
            removed_floating.append((idx + 1, lines[idx].strip()))

    with output_path.open("w", encoding="utf-8") as outfile:
        for idx, line in enumerate(lines):
            if idx in short_line_indices:
                if comment_out:
                    outfile.write(f"* REMOVED SHORT: {line}")
            elif idx in floating_line_indices:
                if comment_out:
                    outfile.write(f"* REMOVED FLOATING ISLAND: {line}")
            else:
                outfile.write(line)

    return removed_shorts, removed_floating


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Remove shorting resistors and resulting floating parasitic islands in NGSPICE netlists."
    )
    parser.add_argument("input_file", type=Path, help="Path to the input .spice/.net file")
    parser.add_argument("-o", "--output", type=Path, help="Output file path")
    parser.add_argument("--net-a", default="GainStage2", help="First net name (default: GainStage2)")
    parser.add_argument("--net-b", default="GND", help="Second net name (default: GND)")
    parser.add_argument("--comment", action="store_true", help="Comment out removed lines instead of deleting")

    args = parser.parse_args()
    output_path = args.output or args.input_file.with_stem(f"{args.input_file.stem}_cleaned")

    shorts, floating = clean_netlist(
        args.input_file,
        output_path,
        net_a=args.net_a,
        net_b=args.net_b,
        comment_out=args.comment,
    )

    print(f"Processed {args.input_file} -> {output_path}")
    print(f"Removed {len(shorts)} shorting resistor(s):")
    for line_num, content in shorts:
        print(f"  Line {line_num}: {content}")

    print(f"Removed {len(floating)} floating-island resistor(s):")
    for line_num, content in floating:
        print(f"  Line {line_num}: {content}")


if __name__ == "__main__":
    main()
