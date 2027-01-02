# Copyright (c) 2026 Jaime Wren
# SPDX-License-Identifier: MIT
"""Offline unit tests for scripts/diff_card_pdfs.py."""

from __future__ import annotations

import struct
import sys
import unittest
import zlib
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts"))

import diff_card_pdfs as dcp


def _make_png(width: int, height: int, rgba_pixels: list[tuple[int, int, int, int]], filter_type: int = 0) -> bytes:
    """Build a minimal valid 8-bit RGBA PNG in pure Python."""
    assert len(rgba_pixels) == width * height

    def chunk(ctype: bytes, payload: bytes) -> bytes:
        crc = zlib.crc32(ctype + payload) & 0xFFFFFFFF
        return struct.pack(">I4s", len(payload), ctype) + payload + struct.pack(">I", crc)

    ihdr = struct.pack(">IIBBBBB", width, height, 8, 6, 0, 0, 0)
    raw = bytearray()
    bpp = 4
    stride = width * bpp
    prev = bytes(stride)
    for y in range(height):
        row = bytearray()
        for x in range(width):
            row.extend(rgba_pixels[y * width + x])
        enc = bytearray(stride)
        if filter_type == 0:
            enc[:] = row
        elif filter_type == 1:
            for i in range(stride):
                left = row[i - bpp] if i >= bpp else 0
                enc[i] = (row[i] - left) & 0xFF
        elif filter_type == 2:
            for i in range(stride):
                enc[i] = (row[i] - prev[i]) & 0xFF
        else:
            raise ValueError(filter_type)
        raw.append(filter_type)
        raw.extend(enc)
        prev = bytes(row)

    return (
        b"\x89PNG\r\n\x1a\n"
        + chunk(b"IHDR", ihdr)
        + chunk(b"IDAT", zlib.compress(bytes(raw)))
        + chunk(b"IEND", b"")
    )


class DiffCardPdfsTests(unittest.TestCase):
    def test_parse_makefile_cards_finds_handouts_and_masters(self) -> None:
        cards = dcp.parse_makefile_cards(REPO_ROOT / "Makefile")
        self.assertIn("src/agy/agy-ide-card.typ", cards)
        self.assertIn("src/egm/egm-card.typ", cards)
        self.assertIn("src/agy/agy-master-card.typ", cards)
        self.assertEqual(len(cards), len(set(cards)))

    def test_decode_png_filters_and_compare_identical_vs_changed(self) -> None:
        white = [(255, 255, 255, 255)] * 4
        one_black = [(0, 0, 0, 255), (255, 255, 255, 255), (255, 255, 255, 255), (255, 255, 255, 255)]

        # Different PNG filters representing identical pixels should still report 0 diff pixels
        png_f0 = _make_png(2, 2, white, filter_type=0)
        png_f1 = _make_png(2, 2, white, filter_type=1)
        png_f2 = _make_png(2, 2, one_black, filter_type=2)

        res_same = dcp.compare_png_pages("demo-card", [png_f0], [png_f1])
        self.assertEqual(res_same.status, "identical")
        self.assertEqual(res_same.diff_pixels, 0)

        res_diff = dcp.compare_png_pages("demo-card", [png_f0], [png_f2])
        self.assertEqual(res_diff.status, "changed")
        self.assertEqual(res_diff.diff_pixels, 1)
        self.assertEqual(res_diff.total_pixels, 4)
        self.assertAlmostEqual(res_diff.diff_pct, 25.0)

    def test_compare_handles_added_removed_and_page_count_change(self) -> None:
        png = _make_png(1, 1, [(255, 255, 255, 255)])
        self.assertEqual(dcp.compare_png_pages("new-card", None, [png]).status, "added")
        self.assertEqual(dcp.compare_png_pages("old-card", [png], None).status, "removed")

        res_pages = dcp.compare_png_pages("grown-card", [png], [png, png])
        self.assertEqual(res_pages.status, "changed")
        self.assertEqual((res_pages.base_pages, res_pages.head_pages), (1, 2))

    def test_render_markdown_report_zero_vs_nonzero_changes(self) -> None:
        all_same = [
            dcp.CardDiffResult("agy-ide-card", "identical", 1, 1),
            dcp.CardDiffResult("egm-card", "identical", 1, 1),
        ]
        md_same = dcp.render_markdown_report(all_same, "abc1234", "HEAD")
        self.assertIn("0 / 2 cards changed", md_same)
        self.assertIn("100% pixel-identical", md_same)

        mixed = [
            dcp.CardDiffResult("agy-ide-card", "identical", 1, 1),
            dcp.CardDiffResult("egm-card", "changed", 1, 1, diff_pixels=25, total_pixels=10000),
            dcp.CardDiffResult("a2ui-card", "added", 0, 1),
        ]
        md_mixed = dcp.render_markdown_report(mixed, "abc1234", "HEAD")
        self.assertIn("2 / 3 card(s) changed", md_mixed)
        self.assertIn("`0.250%` (25 px)", md_mixed)
        self.assertIn("| `a2ui-card` | `0p → 1p` | — | Added |", md_mixed)


if __name__ == "__main__":
    unittest.main()
