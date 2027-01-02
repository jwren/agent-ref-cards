#!/usr/bin/env python3
# Copyright (c) 2026 Jaime Wren
# SPDX-License-Identifier: MIT
"""Informational pixel-by-pixel visual PDF diff between two Git refs.

Zero external dependencies (Python 3.11+ standard library only).
Renders every reference card at 150 PPI via Typst for `--base` and `--head`,
compares decoded PNG pixels, and prints a Markdown report suitable for
`$GITHUB_STEP_SUMMARY`. Always informational (exits 0 on comparison success)
so PRs that intentionally update card visuals are never blocked.
"""

from __future__ import annotations

import argparse
import dataclasses
import re
import struct
import subprocess
import sys
import tempfile
import zlib
from pathlib import Path
from typing import Sequence

DEFAULT_PPI = 150


@dataclasses.dataclass(frozen=True)
class CardDiffResult:
    stem: str
    status: str  # "identical" | "changed" | "added" | "removed"
    base_pages: int
    head_pages: int
    diff_pixels: int = 0
    total_pixels: int = 0

    @property
    def diff_pct(self) -> float:
        if self.total_pixels <= 0:
            return 0.0
        return (self.diff_pixels / self.total_pixels) * 100.0


def parse_makefile_cards(makefile_path: Path) -> list[str]:
    """Extract all handout and master `.typ` card paths from Makefile."""
    text = makefile_path.read_text(encoding="utf-8")
    cards: list[str] = []
    for var_name in ("HANDOUT_SPECS", "MASTER_SPECS"):
        match = re.search(rf"{var_name}\s*:=\s*(.*?)\n\n", text, re.DOTALL)
        if not match:
            continue
        for rel in re.findall(r":([^\s\\]+\.typ)", match.group(1)):
            path = f"src/{rel}"
            if path not in cards:
                cards.append(path)
    return cards


def decode_png_pixels(data: bytes) -> tuple[int, int, int, bytes]:
    """Decode an 8-bit non-interlaced PNG into (width, height, bpp, raw_bytes)."""
    if not data.startswith(b"\x89PNG\r\n\x1a\n"):
        raise ValueError("Invalid PNG signature")
    pos = 8
    width = height = bpp = 0
    idat = bytearray()
    while pos + 8 <= len(data):
        length, ctype = struct.unpack(">I4s", data[pos : pos + 8])
        chunk = data[pos + 8 : pos + 8 + length]
        pos += 12 + length
        if ctype == b"IHDR":
            width, height, bit_depth, color_type, _comp, _filt, interlace = struct.unpack(
                ">IIBBBBB", chunk[:13]
            )
            if bit_depth != 8 or interlace != 0:
                raise ValueError(f"Unsupported PNG format (bit_depth={bit_depth}, interlace={interlace})")
            channels = {0: 1, 2: 3, 4: 2, 6: 4}.get(color_type)
            if channels is None:
                raise ValueError(f"Unsupported PNG color_type={color_type}")
            bpp = channels
        elif ctype == b"IDAT":
            idat.extend(chunk)
        elif ctype == b"IEND":
            break

    raw = zlib.decompress(bytes(idat))
    stride = width * bpp
    out = bytearray(height * stride)
    prev = bytes(stride)
    for y in range(height):
        row_start = y * (stride + 1)
        ftype = raw[row_start]
        row = bytearray(raw[row_start + 1 : row_start + 1 + stride])
        if ftype == 1:
            for i in range(bpp, stride):
                row[i] = (row[i] + row[i - bpp]) & 0xFF
        elif ftype == 2:
            for i in range(stride):
                row[i] = (row[i] + prev[i]) & 0xFF
        elif ftype == 3:
            for i in range(stride):
                a = row[i - bpp] if i >= bpp else 0
                row[i] = (row[i] + ((a + prev[i]) >> 1)) & 0xFF
        elif ftype == 4:
            for i in range(stride):
                a = row[i - bpp] if i >= bpp else 0
                b = prev[i]
                c = prev[i - bpp] if i >= bpp else 0
                p = a + b - c
                pa, pb, pc = abs(p - a), abs(p - b), abs(p - c)
                pr = a if pa <= pb and pa <= pc else (b if pb <= pc else c)
                row[i] = (row[i] + pr) & 0xFF
        elif ftype != 0:
            raise ValueError(f"Unsupported PNG filter type {ftype}")
        out[y * stride : (y + 1) * stride] = row
        prev = bytes(row)
    return width, height, bpp, bytes(out)


def compare_png_pages(
    stem: str,
    base_pages: Sequence[bytes] | None,
    head_pages: Sequence[bytes] | None,
) -> CardDiffResult:
    """Compare rendered PNG page byte sequences for a single card."""
    if base_pages is None and head_pages is not None:
        return CardDiffResult(stem=stem, status="added", base_pages=0, head_pages=len(head_pages))
    if head_pages is None and base_pages is not None:
        return CardDiffResult(stem=stem, status="removed", base_pages=len(base_pages), head_pages=0)
    assert base_pages is not None and head_pages is not None

    if len(base_pages) != len(head_pages):
        return CardDiffResult(
            stem=stem,
            status="changed",
            base_pages=len(base_pages),
            head_pages=len(head_pages),
        )

    diff_px = 0
    total_px = 0
    for bp, hp in zip(base_pages, head_pages):
        if bp == hp:
            continue
        w1, h1, bpp1, d1 = decode_png_pixels(bp)
        w2, h2, bpp2, d2 = decode_png_pixels(hp)
        total_px += w1 * h1
        if (w1, h1, bpp1) != (w2, h2, bpp2):
            diff_px += w1 * h1
        else:
            for off in range(0, len(d1), bpp1):
                if d1[off : off + bpp1] != d2[off : off + bpp1]:
                    diff_px += 1

    if diff_px == 0:
        return CardDiffResult(
            stem=stem,
            status="identical",
            base_pages=len(base_pages),
            head_pages=len(head_pages),
        )
    return CardDiffResult(
        stem=stem,
        status="changed",
        base_pages=len(base_pages),
        head_pages=len(head_pages),
        diff_pixels=diff_px,
        total_pixels=total_px,
    )


def _export_git_ref(ref: str, dest: Path, repo_root: Path) -> None:
    p1 = subprocess.Popen(["git", "archive", ref], cwd=repo_root, stdout=subprocess.PIPE)
    assert p1.stdout is not None
    subprocess.run(["tar", "-x", "-C", str(dest)], stdin=p1.stdout, check=True)
    p1.stdout.close()
    rc = p1.wait()
    if rc != 0:
        raise subprocess.CalledProcessError(rc, ["git", "archive", ref])


def _render_cards_in_dir(root: Path, cards: Sequence[str], ppi: int) -> dict[str, list[bytes]]:
    rendered: dict[str, list[bytes]] = {}
    out_dir = root / ".visual-diff-out"
    out_dir.mkdir(exist_ok=True)
    fonts_dir = root / "assets" / "fonts"
    for rel in cards:
        src = root / rel
        if not src.is_file():
            continue
        stem = src.stem
        pat = str(out_dir / f"{stem}-{{p}}.png")
        subprocess.run(
            [
                "typst",
                "compile",
                "--root",
                str(root),
                "--font-path",
                str(fonts_dir),
                "--ignore-system-fonts",
                "--format",
                "png",
                "--ppi",
                str(ppi),
                str(src),
                pat,
            ],
            check=True,
            capture_output=True,
        )
        rendered[stem] = [p.read_bytes() for p in sorted(out_dir.glob(f"{stem}-*.png"))]
    return rendered


def render_markdown_report(
    results: Sequence[CardDiffResult],
    base_label: str,
    head_label: str,
    ppi: int = DEFAULT_PPI,
) -> str:
    """Format an informational Markdown summary for GitHub Actions Job Summary."""
    changed = [r for r in results if r.status != "identical"]
    total = len(results)
    lines: list[str] = [
        f"### Visual PDF Diff (`{base_label}` → `{head_label}`, {ppi} PPI)",
        "",
    ]

    if not changed:
        lines.append(
            f"✅ **0 / {total} cards changed** — all compiled PDFs are **100% pixel-identical**."
        )
        return "\n".join(lines) + "\n"

    lines.extend(
        [
            f"🖼️ **{len(changed)} / {total} card(s) changed** *(informational — visual changes are expected on content updates)*:",
            "",
            "| Card | Pages | Pixel Diff | Status |",
            "| :--- | :--- | :--- | :--- |",
        ]
    )
    for r in results:
        if r.status == "identical":
            pages_col = f"`{r.head_pages}p`"
            diff_col = "`0.000%`"
            status_col = "Identical"
        elif r.status == "added":
            pages_col = f"`0p → {r.head_pages}p`"
            diff_col = "—"
            status_col = "Added"
        elif r.status == "removed":
            pages_col = f"`{r.base_pages}p → 0p`"
            diff_col = "—"
            status_col = "Removed"
        else:
            pages_col = f"`{r.base_pages}p → {r.head_pages}p`"
            diff_col = (
                f"`{r.diff_pct:.3f}%` ({r.diff_pixels:,} px)"
                if r.total_pixels > 0
                else "page count changed"
            )
            status_col = "Changed"
        lines.append(f"| `{r.stem}` | {pages_col} | {diff_col} | {status_col} |")

    return "\n".join(lines) + "\n"


def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Informational pixel-by-pixel visual PDF diff between two Git refs."
    )
    parser.add_argument("--base", required=True, help="Base Git ref or SHA (e.g. main)")
    parser.add_argument("--head", default="HEAD", help="Head Git ref or SHA (default: HEAD)")
    parser.add_argument("--ppi", type=int, default=DEFAULT_PPI, help=f"Render PPI (default: {DEFAULT_PPI})")
    parser.add_argument("--repo", type=Path, default=Path("."), help="Repository root path")
    parser.add_argument("--output-md", type=Path, default=None, help="Write Markdown report to file")
    args = parser.parse_args(argv)

    repo_root = args.repo.resolve()
    with tempfile.TemporaryDirectory() as tmp:
        tmp_path = Path(tmp)
        base_dir = tmp_path / "base"
        head_dir = tmp_path / "head"
        base_dir.mkdir()
        head_dir.mkdir()

        _export_git_ref(args.base, base_dir, repo_root)
        _export_git_ref(args.head, head_dir, repo_root)

        base_cards = parse_makefile_cards(base_dir / "Makefile") if (base_dir / "Makefile").is_file() else []
        head_cards = parse_makefile_cards(head_dir / "Makefile") if (head_dir / "Makefile").is_file() else []
        ordered_cards = list(dict.fromkeys([*head_cards, *base_cards]))

        base_rendered = _render_cards_in_dir(base_dir, ordered_cards, args.ppi)
        head_rendered = _render_cards_in_dir(head_dir, ordered_cards, args.ppi)

    stems = list(dict.fromkeys([Path(c).stem for c in ordered_cards]))
    results = [
        compare_png_pages(stem, base_rendered.get(stem), head_rendered.get(stem))
        for stem in stems
        if stem in base_rendered or stem in head_rendered
    ]

    md = render_markdown_report(
        results,
        base_label=args.base[:12],
        head_label=args.head[:12],
        ppi=args.ppi,
    )
    if args.output_md:
        args.output_md.parent.mkdir(parents=True, exist_ok=True)
        args.output_md.write_text(md, encoding="utf-8")
    else:
        sys.stdout.write(md)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
