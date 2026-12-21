"""Reproduce the tensor research results. Python 3.9+, C++17 for the sieve.

Use --cross-check for the second traversal and --numerical for NumPy.
Scripts are compared with tracked JSON files without overwriting them.
"""

import argparse
from difflib import unified_diff
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
CHECKS = (
    ("colored_carry_experiments", "colored_carry_results"),
    ("check_adelic_windows", "adelic_window_results"),
    ("check_carry_window", "carry_window_results"),
    ("check_closing_transport", "closing_transport_results"),
    ("check_e8_carries", "e8_carry_results"),
    ("primitive_frequency", "primitive_frequency_results"),
    ("opposite_points", "opposite_point_results"),
    ("check_delay_sums", "delay_sum_results"),
    ("check_walsh_switches", "walsh_switch_results"),
    ("check_walsh_windows", "walsh_window_results"),
    ("check_window_defects", "window_defect_results"),
    ("check_dyadic_cycles", "dyadic_cycle_results"),
    ("check_block_sums", "block_sum_results"),
    ("cycle_rank_certificate", "cycle_rank_results"),
)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cross-check", action="store_true",
                        help="also verify the rank certificate by direct search")
    parser.add_argument("--numerical", action="store_true",
                        help="run the optional NumPy checks of the real restrictions")
    args = parser.parse_args()
    if not __debug__:
        parser.error("run with assertions enabled")
    for test, output in CHECKS:
        print(f"Checking {test}.py", flush=True)
        command = [sys.executable, f"{test}.py"]
        if args.cross_check and test == "cycle_rank_certificate":
            command.append("--cross-check")
        result = subprocess.check_output(command, cwd=HERE)
        path = HERE / f"{output}.json"
        expected = path.read_bytes()
        if result != expected:
            sys.stderr.writelines(unified_diff(
                expected.decode().splitlines(keepends=True),
                result.decode().splitlines(keepends=True),
                fromfile=path.name, tofile=f"{test}.py output"))
            raise SystemExit(f"{path.name} did not reproduce")
    print(f"Matched {len(CHECKS)} result files.", flush=True)
    if args.numerical:
        subprocess.run([sys.executable, "check_approximate_sums.py"], cwd=HERE, check=True)


if __name__ == "__main__":
    main()
