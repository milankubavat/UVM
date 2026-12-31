#!/usr/bin/env python3
"""Runner for UVM Design Pattern examples (SV++ simulation and svlang lint)."""

import argparse
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

PATTERNS = [
    ("01_strategy", "strategy_test"),
    ("02_state", "state_test"),
    ("03_decorator", "decorator_test"),
    ("04_chain_of_responsibility", "cor_test"),
    ("05_mediator", "mediator_test"),
    ("06_specification", "spec_test"),
]


def resolve_uvm_home() -> str:
    env_home = os.environ.get("UVM_HOME")
    if env_home and Path(env_home, "uvm_pkg.sv").is_file():
        return env_home
    for candidate in (
        Path.home() / ".local/share/svpp/uvm",
        Path("/Applications/SV++.app/Contents/share/uvm"),
    ):
        if (candidate / "uvm_pkg.sv").is_file():
            return str(candidate)
    sys.exit("ERROR: UVM_HOME not found; set UVM_HOME to a directory containing uvm_pkg.sv")


def run_lint(root: Path, pat_dir: str) -> None:
    svlang = shutil.which("svlang") or str(Path.home() / ".local/bin/svlang")
    uvm_home = resolve_uvm_home()
    cmd = [
        svlang,
        "lint",
        "--no-config",
        "--strict-waivers",
        "--conformance",
        "-I",
        uvm_home,
        "-D",
        "UVM_NO_DPI",
        f"{uvm_home}/uvm_pkg.sv",
        "-F",
        "filelist.f",
        "-top",
        "top",
    ]
    print(f"==> [lint] design_patterns/{pat_dir}")
    res = subprocess.run(cmd, cwd=root / pat_dir)
    if res.returncode != 0:
        sys.exit(res.returncode)


def run_sim(root: Path, pat_dir: str, test_name: str) -> None:
    svpp = shutil.which("sv++") or str(Path.home() / ".local/bin/sv++")
    cmd = [
        svpp,
        "-uvm",
        "-F",
        "filelist.f",
        "--top",
        "top",
        f"+UVM_TESTNAME={test_name}",
        "+UVM_VERBOSITY=UVM_LOW",
    ]
    print(f"==> [sim]  design_patterns/{pat_dir} ({test_name})")
    res = subprocess.run(cmd, cwd=root / pat_dir, capture_output=True, text=True)
    # Remove auto-generated transaction log to keep workspace clean
    tr_log = root / pat_dir / "tr_db.log"
    if tr_log.exists():
        tr_log.unlink()
    if res.returncode != 0:
        print(res.stdout)
        print(res.stderr, file=sys.stderr)
        sys.exit(res.returncode)
    if re.search(r"UVM_(ERROR|FATAL)\s*:\s*[1-9]", res.stdout):
        print(res.stdout)
        sys.exit(f"ERROR: UVM_ERROR/UVM_FATAL detected in {pat_dir} ({test_name})")
    for line in res.stdout.splitlines():
        if "PASSED" in line:
            print("   ", line.strip())


def main() -> None:
    parser = argparse.ArgumentParser(description="Run UVM Design Pattern examples")
    parser.add_argument(
        "-p",
        "--pattern",
        default="all",
        help="Pattern directory name (e.g. 01_strategy) or 'all' (default: all)",
    )
    parser.add_argument(
        "--lint",
        action="store_true",
        help="Run svlang lint --strict-waivers --conformance instead of simulation",
    )
    args = parser.parse_args()

    root = Path(__file__).resolve().parent
    selected = (
        PATTERNS
        if args.pattern == "all"
        else [p for p in PATTERNS if p[0] == args.pattern]
    )
    if not selected:
        valid = ", ".join(p[0] for p in PATTERNS)
        sys.exit(f"ERROR: unknown pattern '{args.pattern}'. Valid: all, {valid}")

    for pat_dir, test_name in selected:
        if args.lint:
            run_lint(root, pat_dir)
        else:
            run_sim(root, pat_dir, test_name)


if __name__ == "__main__":
    main()
