#!/usr/bin/env python3
# Copyright (c) 2026 Jaime Wren
# SPDX-License-Identifier: MIT
"""Run `typst compile` and fail if any `warning:` diagnostic is emitted.

Zero external dependencies (Python 3.11+ standard library only).
"""

from __future__ import annotations

import re
import subprocess
import sys
from typing import Sequence

WARNING_RE = re.compile(r"^warning:", re.MULTILINE)


def run_typst_strict(args: Sequence[str], typst_bin: str = "typst") -> int:
    proc = subprocess.run(
        [typst_bin, "compile", *args],
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
    )
    if proc.stdout:
        sys.stdout.write(proc.stdout)
    if proc.stderr:
        sys.stderr.write(proc.stderr)
    if proc.returncode != 0:
        return proc.returncode
    combined = f"{proc.stdout}\n{proc.stderr}"
    if WARNING_RE.search(combined):
        sys.stderr.write("✗ Typst emitted compiler warning(s) — failing strict build.\n")
        return 1
    return 0


def main(argv: Sequence[str] | None = None) -> int:
    args = list(sys.argv[1:] if argv is None else argv)
    return run_typst_strict(args)


if __name__ == "__main__":
    raise SystemExit(main())
