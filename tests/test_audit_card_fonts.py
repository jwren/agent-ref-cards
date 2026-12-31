# Copyright (c) 2026 Jaime Wren
# SPDX-License-Identifier: MIT
"""Offline unit tests for .agents/skills/usability-of-cards/scripts/audit_card_fonts.py."""

from __future__ import annotations

import io
import sys
import tempfile
import unittest
import zlib
from contextlib import redirect_stdout
from pathlib import Path
from typing import Sequence

REPO_ROOT = Path(__file__).resolve().parents[1]
AUDIT_SCRIPTS_DIR = REPO_ROOT / ".agents" / "skills" / "usability-of-cards" / "scripts"
sys.path.insert(0, str(AUDIT_SCRIPTS_DIR))

import audit_card_fonts as acf


def _encode_utf16be_hex(text: str) -> bytes:
    payload = b"\xfe\xff" + text.encode("utf-16-be")
    return b"<" + payload.hex().upper().encode("ascii") + b">"


def _build_synthetic_pdf(
    page_streams: Sequence[bytes],
    *,
    mediabox: tuple[int, int, int, int] = (0, 0, 612, 792),
    font_name: str | None = "Inter-Regular",
    use_cid_font: bool = False,
    title: str | None = "Test Reference Card",
    author: str | None = "Jaime Wren",
    subject: str | None = "v2026.12.30 • Demo v1.0.0 • Copyright (c) 2026 Jaime Wren (MIT License)",
    subject_hex: bool = True,
    uris: Sequence[str] = ("https://opensource.org/license/mit", "https://github.com/jwren/agent-ref-cards"),
    compress_stream: bool = False,
) -> bytes:
    """Assemble a minimal, standards-compliant PDF in memory for testing audit_card_fonts."""
    objects: dict[int, bytes] = {}
    next_id = 1

    def alloc(body: bytes) -> int:
        nonlocal next_id
        oid = next_id
        next_id += 1
        objects[oid] = body
        return oid

    # Font objects
    if use_cid_font:
        fd_id = alloc(b"<< /Type /FontDescriptor /CapHeight 720 /Descent -220 >>")
        desc_id = alloc(
            f"<< /Type /Font /Subtype /CIDFontType2 /DW 500 /FontDescriptor {fd_id} 0 R >>".encode("ascii")
        )
        tounicode_stream = (
            b"beginbfchar\n"
            b"<0001> <0041>\n"
            b"<0002> <0042>\n"
            b"<0003> <0043>\n"
            b"endbfchar\n"
        )
        tu_id = alloc(
            f"<< /Length {len(tounicode_stream)} >>\nstream\n".encode("ascii")
            + tounicode_stream
            + b"\nendstream"
        )
        base_part = f"/BaseFont /ABCDEF+{font_name} " if font_name else ""
        font_id = alloc(
            f"<< /Type /Font /Subtype /Type0 {base_part}"
            f"/DescendantFonts [{desc_id} 0 R] /ToUnicode {tu_id} 0 R >>".encode("ascii")
        )
    else:
        if font_name is not None:
            font_id = alloc(
                f"<< /Type /Font /Subtype /Type1 /BaseFont /{font_name} >>".encode("ascii")
            )
        else:
            # Type 3 bitmap font without /BaseFont -> parsed as "unknown"
            font_id = alloc(b"<< /Type /Font /Subtype /Type3 /FontBBox [0 0 1000 1000] >>")

    res_id = alloc(f"<< /Font << /F1 {font_id} 0 R >> >>".encode("ascii"))

    # Link annotations
    annot_ids: list[int] = []
    for uri in uris:
        annot_ids.append(
            alloc(
                f"<< /Type /Annot /Subtype /Link /Rect [50 20 150 28] "
                f"/A << /Type /Action /S /URI /URI ({uri}) >> >>".encode("utf-8")
            )
        )

    # Reserve Pages root ID
    pages_id = alloc(b"")
    page_ids: list[int] = []
    mb = f"[{mediabox[0]} {mediabox[1]} {mediabox[2]} {mediabox[3]}]"
    for raw_stream in page_streams:
        if compress_stream:
            payload = zlib.compress(raw_stream)
            hdr = f"<< /Length {len(payload)} /Filter /FlateDecode >>\nstream\n".encode("ascii")
        else:
            payload = raw_stream
            hdr = f"<< /Length {len(payload)} >>\nstream\n".encode("ascii")
        stream_id = alloc(hdr + payload + b"\nendstream")
        annots_entry = (
            f" /Annots [{' '.join(f'{aid} 0 R' for aid in annot_ids)}]" if annot_ids and not page_ids else ""
        )
        page_id = alloc(
            f"<< /Type /Page /Parent {pages_id} 0 R /MediaBox {mb} "
            f"/Resources {res_id} 0 R /Contents {stream_id} 0 R{annots_entry} >>".encode("ascii")
        )
        page_ids.append(page_id)

    kids = " ".join(f"{pid} 0 R" for pid in page_ids)
    objects[pages_id] = f"<< /Type /Pages /Kids [{kids}] /Count {len(page_ids)} >>".encode("ascii")
    catalog_id = alloc(f"<< /Type /Catalog /Pages {pages_id} 0 R >>".encode("ascii"))

    info_parts: list[bytes] = []
    if title is not None:
        info_parts.append(b"/Title(" + title.encode("utf-8") + b")")
    if author is not None:
        info_parts.append(b"/Author(" + author.encode("utf-8") + b")")
    if subject is not None:
        if subject_hex:
            info_parts.append(b"/Subject" + _encode_utf16be_hex(subject))
        else:
            info_parts.append(b"/Subject(" + subject.encode("utf-8") + b")")
    info_id = alloc(b"<<" + b"".join(info_parts) + b">>") if info_parts else None

    out = bytearray(b"%PDF-1.7\n")
    for oid in sorted(objects):
        out.extend(f"{oid} 0 obj\n".encode("ascii"))
        out.extend(objects[oid])
        out.extend(b"\nendobj\n")

    info_ref = f" /Info {info_id} 0 R" if info_id is not None else ""
    out.extend(
        f"trailer\n<< /Size {next_id} /Root {catalog_id} 0 R{info_ref} >>\n%%EOF\n".encode("ascii")
    )
    return bytes(out)


class LowLevelParserTests(unittest.TestCase):
    def test_matrix_math_and_apply(self) -> None:
        # Scale by 2, then translate by (10, 20)
        scale = (2.0, 0.0, 0.0, 2.0, 0.0, 0.0)
        translate = (1.0, 0.0, 0.0, 1.0, 10.0, 20.0)
        combined = acf._mat_mul(scale, translate)
        self.assertEqual(combined, (2.0, 0.0, 0.0, 2.0, 10.0, 20.0))
        self.assertEqual(acf._mat_apply(combined, 3.0, 4.0), (16.0, 28.0))

        # Translate by (10, 20), then scale by 2
        combined_rev = acf._mat_mul(translate, scale)
        self.assertEqual(acf._mat_apply(combined_rev, 3.0, 4.0), (26.0, 48.0))

    def test_objstm_expansion(self) -> None:
        inner_obj_10 = b"<< /Title (From ObjStm) >>"
        inner_obj_11 = b"<< /Author (Compressed) >>"
        header = f"10 0 11 {len(inner_obj_10)} ".encode("ascii")
        first = len(header)
        raw_stream = header + inner_obj_10 + inner_obj_11
        compressed = zlib.compress(raw_stream)
        pdf = (
            b"%PDF-1.7\n1 0 obj\n"
            + f"<< /Type /ObjStm /N 2 /First {first} /Length {len(compressed)} /Filter /FlateDecode >>\nstream\n".encode(
                "ascii"
            )
            + compressed
            + b"\nendstream\nendobj\n%%EOF\n"
        )
        objs = acf._parse_objects(pdf)
        self.assertIn(10, objs)
        self.assertIn(11, objs)
        self.assertEqual(objs[10], inner_obj_10)
        self.assertEqual(objs[11], inner_obj_11)

    def test_extract_pdf_dict_string_balanced_parens_and_utf16be_hex(self) -> None:
        body = (
            b"<< /Title(Elephant-Goldfish Model (EGM) Reference Card)"
            b"/Author(Jaime \\(J\\) Wren)"
            b"/Subject" + _encode_utf16be_hex("v2026.12.30 • EGM v0.2.0") + b" >>"
        )
        self.assertEqual(
            acf._extract_pdf_dict_string(body, b"/Title"),
            "Elephant-Goldfish Model (EGM) Reference Card",
        )
        self.assertEqual(acf._extract_pdf_dict_string(body, b"/Author"), "Jaime (J) Wren")
        self.assertEqual(acf._extract_pdf_dict_string(body, b"/Subject"), "v2026.12.30 • EGM v0.2.0")

    def test_validate_uri_rules(self) -> None:
        self.assertIsNone(acf._validate_uri("https://github.com/jwren/agent-ref-cards"))
        self.assertIsNone(acf._validate_uri("https://egm.dev"))
        for bad in (
            "",
            "http://example.org/insecure",
            "javascript:alert(1)",
            "/relative/path",
            "https://localhost/no-dot",
            "https://github.com/jwren/has space",
            "https://example.com/placeholder",
            "https://github.com/jwren/TODO",
        ):
            with self.subTest(uri=bad):
                self.assertIsNotNone(acf._validate_uri(bad))


class AuditPdfIntegrationTests(unittest.TestCase):
    def _run_audit(self, pdf_bytes: bytes, **kwargs) -> tuple[bool, str]:
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "test-card.pdf"
            path.write_bytes(pdf_bytes)
            buf = io.StringIO()
            with redirect_stdout(buf):
                passed = acf.audit_pdf(str(path), **kwargs)
            return passed, buf.getvalue()

    def test_valid_pdf_passes_all_checks(self) -> None:
        stream = (
            b"q 30 60 260 680 re W n\n"
            b"BT /F1 8 Tf 1 0 0 1 40 700 Tm (Left Column Body) Tj ET\n"
            b"BT /F1 7 Tf 1 0 0 1 40 120 Tm (Left Bottom) Tj ET\n"
            b"Q\n"
            b"q 320 60 260 680 re W n\n"
            b"BT /F1 7 Tf 1 0 0 1 330 140 Tm (Right Bottom) Tj ET\n"
            b"Q\n"
            b"BT /F1 6 Tf 1 0 0 1 220 22 Tm (MIT License) Tj ET\n"
        )
        pdf = _build_synthetic_pdf([stream], compress_stream=True)
        passed, out = self._run_audit(
            pdf,
            require_metadata=True,
            expected_version="v2026.12.30",
            expected_substrings=["v1.0.0"],
        )
        self.assertTrue(passed, out)
        self.assertIn("Bottom clearance above footer", out)
        self.assertIn("Column bottom balance", out)

    def test_font_size_floor_failure(self) -> None:
        stream = b"BT /F1 5.5 Tf 1 0 0 1 40 700 Tm (Too Small) Tj ET\n"
        pdf = _build_synthetic_pdf([stream])
        passed, out = self._run_audit(pdf, quiet=True)
        self.assertFalse(passed)
        self.assertIn("Sub-floor fonts", out)

    def test_four_edge_margin_failures(self) -> None:
        cases = [
            ("Top", b"BT /F1 8 Tf 1 0 0 1 100 780 Tm (Near Top) Tj ET\n"),
            ("Bottom", b"BT /F1 8 Tf 1 0 0 1 100 10 Tm (Near Bottom) Tj ET\n"),
            ("Left", b"BT /F1 8 Tf 1 0 0 1 10 400 Tm (Near Left) Tj ET\n"),
            ("Right", b"BT /F1 8 Tf 1 0 0 1 560 400 Tm (Near Right Edge Text) Tj ET\n"),
        ]
        for edge, stream in cases:
            with self.subTest(edge=edge):
                pdf = _build_synthetic_pdf([stream])
                passed, out = self._run_audit(pdf, quiet=True)
                self.assertFalse(passed, out)
                self.assertIn(f"{edge} margin", out)

    def test_page_count_failure(self) -> None:
        stream = b"BT /F1 8 Tf 1 0 0 1 40 700 Tm (Page Text) Tj ET\n"
        pdf = _build_synthetic_pdf([stream, stream])
        passed, out = self._run_audit(pdf, max_pages=1, quiet=True)
        self.assertFalse(passed)
        self.assertIn("Page count 2 exceeds target 1", out)

    def test_text_overlap_detection(self) -> None:
        colliding = (
            b"BT /F1 8 Tf 1 0 0 1 40 700 Tm (First Run Text) Tj ET\n"
            b"BT /F1 8 Tf 1 0 0 1 50 700 Tm (Colliding Run) Tj ET\n"
        )
        passed, out = self._run_audit(_build_synthetic_pdf([colliding]), quiet=True)
        self.assertFalse(passed)
        self.assertIn("Text collision", out)

        separated = (
            b"BT /F1 8 Tf 1 0 0 1 40 700 Tm (Line One) Tj ET\n"
            b"BT /F1 8 Tf 1 0 0 1 40 680 Tm (Line Two) Tj ET\n"
        )
        passed_sep, out_sep = self._run_audit(_build_synthetic_pdf([separated]), quiet=True)
        self.assertTrue(passed_sep, out_sep)

    def test_unknown_font_fails_unless_allowed(self) -> None:
        stream = b"BT /F1 8 Tf 1 0 0 1 40 700 Tm (Emoji Fallback) Tj ET\n"
        pdf = _build_synthetic_pdf([stream], font_name=None)

        passed_strict, out_strict = self._run_audit(pdf, quiet=True)
        self.assertFalse(passed_strict)
        self.assertIn("Unknown/unembedded font runs", out_strict)

        passed_allowed, out_allowed = self._run_audit(pdf, allow_unknown_fonts=True, quiet=True)
        self.assertTrue(passed_allowed, out_allowed)

    def test_notdef_cid0_glyph_fails(self) -> None:
        # <000100000002> contains CID 0 (tofu) between 'A' and 'B'
        stream = b"BT /F1 8 Tf 1 0 0 1 40 700 Tm <000100000002> Tj ET\n"
        pdf = _build_synthetic_pdf([stream], use_cid_font=True)
        passed, out = self._run_audit(pdf, quiet=True)
        self.assertFalse(passed)
        self.assertIn("Missing-glyph (.notdef) runs", out)

        # Standalone CID 0 with no mapped text must still fail
        solo_tofu = (
            b"BT /F1 8 Tf 1 0 0 1 40 700 Tm <0001> Tj ET\n"
            b"BT /F1 8 Tf 1 0 0 1 40 680 Tm <0000> Tj ET\n"
        )
        passed_solo, out_solo = self._run_audit(
            _build_synthetic_pdf([solo_tofu], use_cid_font=True), quiet=True
        )
        self.assertFalse(passed_solo)
        self.assertIn("Missing-glyph (.notdef) runs", out_solo)

    def test_clip_box_overflow_re_and_path_and_gstate_restore(self) -> None:
        # 1. Right-edge overflow inside a `re W n` clip box (x from 40 to 90; text ~ 100pt wide)
        overflow_re = (
            b"q 40 680 50 40 re W n\n"
            b"BT /F1 8 Tf 1 0 0 1 45 700 Tm (Very Long Clipped Line Of Text) Tj ET\n"
            b"Q\n"
        )
        passed, out = self._run_audit(_build_synthetic_pdf([overflow_re]), quiet=True)
        self.assertFalse(passed)
        self.assertIn("Clip-box overflow", out)
        self.assertIn("right", out)

        # 2. Right-edge overflow inside a Typst-style `m / l / c / h W n` rounded path clip
        overflow_path = (
            b"q 40 720 m 90 720 l 90 680 l 40 680 l h W n\n"
            b"BT /F1 8 Tf 1 0 0 1 45 700 Tm (Clipped Path Overflow Text) Tj ET\n"
            b"Q\n"
        )
        passed_p, out_p = self._run_audit(_build_synthetic_pdf([overflow_path]), quiet=True)
        self.assertFalse(passed_p)
        self.assertIn("Clip-box overflow", out_p)

        # 3. After `Q`, clip rect is popped so text outside the previous box passes
        restored = (
            b"q 40 680 50 40 re W n\n"
            b"BT /F1 8 Tf 1 0 0 1 45 700 Tm (Fit) Tj ET\n"
            b"Q\n"
            b"BT /F1 8 Tf 1 0 0 1 200 700 Tm (Unclipped Outside Previous Box) Tj ET\n"
        )
        passed_r, out_r = self._run_audit(_build_synthetic_pdf([restored]), quiet=True)
        self.assertTrue(passed_r, out_r)

    def test_metadata_version_and_tool_parity(self) -> None:
        stream = b"BT /F1 8 Tf 1 0 0 1 40 700 Tm (Body) Tj ET\n"

        # Mismatched VERSION
        pdf_stale = _build_synthetic_pdf([stream], subject="v2025.01.01 • Demo v1.0.0")
        passed, out = self._run_audit(pdf_stale, expected_version="v2026.12.30", quiet=True)
        self.assertFalse(passed)
        self.assertIn("v2026.12.30", out)

        # Mismatched tool version
        pdf_wrong_tool = _build_synthetic_pdf([stream], subject="v2026.12.30 • Demo v0.9.0")
        passed_t, out_t = self._run_audit(
            pdf_wrong_tool,
            expected_version="v2026.12.30",
            expected_substrings=["v1.0.0"],
            quiet=True,
        )
        self.assertFalse(passed_t)
        self.assertIn("v1.0.0", out_t)

        # Missing /Author
        pdf_no_author = _build_synthetic_pdf([stream], author=None)
        passed_a, out_a = self._run_audit(pdf_no_author, require_metadata=True, quiet=True)
        self.assertFalse(passed_a)
        self.assertIn("/Author", out_a)

    def test_hyperlink_uri_hygiene_failure(self) -> None:
        stream = b"BT /F1 8 Tf 1 0 0 1 40 700 Tm (Body) Tj ET\n"
        pdf_bad_uri = _build_synthetic_pdf(
            [stream],
            uris=("https://github.com/jwren/agent-ref-cards", "http://insecure.example.org/docs"),
        )
        passed, out = self._run_audit(pdf_bad_uri, quiet=True)
        self.assertFalse(passed)
        self.assertIn("Bad URI", out)


if __name__ == "__main__":
    unittest.main()
