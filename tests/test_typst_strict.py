# Copyright (c) 2026 Jaime Wren
# SPDX-License-Identifier: MIT
"""Offline unit tests for scripts/typst_strict.py."""

from __future__ import annotations

import io
import subprocess
import sys
import unittest
from contextlib import redirect_stderr
from pathlib import Path
from unittest import mock

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts"))

import typst_strict as ts


class TypstStrictTests(unittest.TestCase):
    def test_clean_compile_passes(self) -> None:
        ok = subprocess.CompletedProcess(["typst", "compile"], 0, stdout="", stderr="")
        with mock.patch("subprocess.run", return_value=ok):
            self.assertEqual(ts.run_typst_strict(["a.typ", "a.pdf"]), 0)

    def test_warning_diagnostic_fails_strict_build(self) -> None:
        warn = subprocess.CompletedProcess(
            ["typst", "compile"],
            0,
            stdout="",
            stderr="warning: unknown font family: arial\n",
        )
        err_buf = io.StringIO()
        with mock.patch("subprocess.run", return_value=warn), redirect_stderr(err_buf):
            rc = ts.run_typst_strict(["a.typ", "a.pdf"])
        self.assertEqual(rc, 1)
        self.assertIn("unknown font family", err_buf.getvalue())
        self.assertIn("failing strict build", err_buf.getvalue())

    def test_nonzero_exit_code_propagates(self) -> None:
        fail = subprocess.CompletedProcess(
            ["typst", "compile"],
            2,
            stdout="",
            stderr="error: expected expression\n",
        )
        err_buf = io.StringIO()
        with mock.patch("subprocess.run", return_value=fail), redirect_stderr(err_buf):
            self.assertEqual(ts.run_typst_strict(["a.typ", "a.pdf"]), 2)


if __name__ == "__main__":
    unittest.main()
