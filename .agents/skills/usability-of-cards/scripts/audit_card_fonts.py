#!/usr/bin/env python3
# Copyright (c) 2026 Jaime Wren
# SPDX-License-Identifier: MIT
# /// script
# requires-python = ">=3.9"
# dependencies = []
# ///
"""
audit_card_fonts.py — Audit PDF typography and physical printer margin usability.

Zero external dependencies (pure Python 3 standard library); works offline, inside
sandboxes, in CI, and with `python3` or `uv run`.

Verifies:
1. Font Size Legibility Floor: Ensures no text drops below the minimum legible
   floor (default: 6.0 pt).
2. Font Embedding & Glyph Integrity: Ensures zero `unknown` font runs (e.g.,
   unembedded/Type 3 bitmap emoji) and zero `.notdef` (`CID 0` / tofu) glyphs.
3. Printer Hardware Margin Clearance: Ensures no text falls inside office/laser
   printer unprintable hardware gripper margins on all four edges (Top, Bottom,
   Left, Right; Brother/HP/Canon minimum: 0.25 in / 18.0 pt).
4. Page Count: Confirms each 1-page handout strictly fits on exactly 1 page.
5. Text Overlap / Collision Detection: Detects 2D text-run bounding-box
   collisions (both horizontal column spillover and vertical descender/ascender
   collisions such as title-to-subtitle overlap).
6. Clip-Box Overflow Detection: Tracks PDF clipping paths (`W`/`W*` + `n`)
   across `q`/`Q` graphics state to catch silent text truncation inside
   `card(..., clip: true)` containers.
7. Embedded PDF Metadata & Version Parity: Verifies non-empty `/Title` and
   `/Author`, and (when configured) that `/Subject` embeds the root `VERSION`
   and matching `tool-versions.toml` version string.
8. Hyperlink (`/URI`) Hygiene: Validates every `/URI` link annotation is a
   well-formed `https://` URL with a valid host and no placeholders.
9. Informational Page-Fill & Column Balance: Reports vertical clearance above
   the footer and left/right column bottom balance.

Usage:
    python3 audit_card_fonts.py <pdf_path> [<pdf_path> ...] [--floor FLOAT] [--min-margin FLOAT] [--max-overlap FLOAT]
"""

import argparse
import math
import re
import sys
import urllib.parse
import zlib
from collections import Counter
from pathlib import Path
from typing import Dict, List, Optional, Sequence, Tuple

try:
    import tomllib  # Python 3.11+
except ImportError:  # pragma: no cover - Python <3.11 fallback
    tomllib = None  # type: ignore[assignment]


# ---------------------------------------------------------------------------
# Minimal pure-stdlib PDF parser (supports Typst & standard PDFs)
# ---------------------------------------------------------------------------

def _mat_mul(m2: Tuple[float, ...], m1: Tuple[float, ...]) -> Tuple[float, ...]:
    """PDF matrix concatenation: apply m2 then m1 (row-vector convention)."""
    a2, b2, c2, d2, e2, f2 = m2
    a1, b1, c1, d1, e1, f1 = m1
    return (
        a2 * a1 + b2 * c1,
        a2 * b1 + b2 * d1,
        c2 * a1 + d2 * c1,
        c2 * b1 + d2 * d1,
        e2 * a1 + f2 * c1 + e1,
        e2 * b1 + f2 * d1 + f1,
    )


def _mat_apply(m: Tuple[float, ...], x: float, y: float) -> Tuple[float, float]:
    a, b, c, d, e, f = m
    return (a * x + c * y + e, b * x + d * y + f)


def _parse_objects(data: bytes) -> Dict[int, bytes]:
    """Extract numbered indirect objects (including objects inside /ObjStm)."""
    objs: Dict[int, bytes] = {}
    for m in re.finditer(rb"(?:^|[\r\n])(\d+)\s+\d+\s+obj\b(.*?)endobj", data, re.S):
        objs[int(m.group(1))] = m.group(2)

    # Expand compressed object streams (/Type /ObjStm) if present
    for body in list(objs.values()):
        if b"/Type /ObjStm" in body or b"/Type/ObjStm" in body:
            stream = _extract_stream(body, objs)
            if not stream:
                continue
            m_first = re.search(rb"/First\s+(\d+)", body)
            m_n = re.search(rb"/N\s+(\d+)", body)
            if not (m_first and m_n):
                continue
            first = int(m_first.group(1))
            n = int(m_n.group(1))
            header = stream[:first].decode("latin1", "replace").split()
            if len(header) < 2 * n:
                continue
            pairs = [(int(header[2 * i]), int(header[2 * i + 1])) for i in range(n)]
            for idx, (obj_num, offset) in enumerate(pairs):
                start = first + offset
                end = first + pairs[idx + 1][1] if idx + 1 < n else len(stream)
                objs[obj_num] = stream[start:end]
    return objs


def _extract_stream(obj_body: bytes, objs: Optional[Dict[int, bytes]] = None) -> Optional[bytes]:
    m_start = re.search(rb"stream\r?\n", obj_body)
    if not m_start:
        return None
    start = m_start.end()
    header = obj_body[: m_start.start()]

    # Prefer exact /Length byte slicing (spec-compliant; immune to binary bytes like 0x0D before endstream)
    length: Optional[int] = None
    m_len_ref = re.search(rb"/Length\s+(\d+)\s+\d+\s+R", header)
    if m_len_ref and objs and int(m_len_ref.group(1)) in objs:
        m_int = re.search(rb"\d+", objs[int(m_len_ref.group(1))])
        if m_int:
            length = int(m_int.group(0))
    else:
        m_len = re.search(rb"/Length\s+(\d+)", header)
        if m_len:
            length = int(m_len.group(1))

    if length is not None and start + length <= len(obj_body):
        raw = obj_body[start : start + length]
    else:
        end = obj_body.rfind(b"endstream")
        if end == -1 or end < start:
            return None
        raw = obj_body[start:end]
        if raw.endswith(b"\r\n"):
            raw = raw[:-2]
        elif raw.endswith(b"\n") or raw.endswith(b"\r"):
            raw = raw[:-1]

    if b"/FlateDecode" in header:
        try:
            return zlib.decompress(raw)
        except zlib.error:
            return None
    return raw


def _parse_tounicode(cmap_bytes: bytes) -> Dict[int, str]:
    """Parse /ToUnicode CMap (beginbfchar and beginbfrange) -> {cid: unicode_str}."""
    cmap: Dict[int, str] = {}
    text = cmap_bytes.decode("latin1", "replace")

    for block in re.findall(r"beginbfchar(.*?)endbfchar", text, re.S):
        for src_hex, dst_hex in re.findall(r"<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]+)>", block):
            try:
                cid = int(src_hex, 16)
                cmap[cid] = bytes.fromhex(dst_hex).decode("utf-16-be", "replace")
            except ValueError:
                pass

    for block in re.findall(r"beginbfrange(.*?)endbfrange", text, re.S):
        for m in re.finditer(
            r"<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]+)>\s*(?:<([0-9A-Fa-f]+)>|\[([^\]]+)\])",
            block,
        ):
            start_cid = int(m.group(1), 16)
            end_cid = int(m.group(2), 16)
            if m.group(3):
                dst_start = int(m.group(3), 16)
                byte_len = max(2, len(m.group(3)) // 2)
                for offset in range(end_cid - start_cid + 1):
                    try:
                        val = (dst_start + offset).to_bytes(byte_len, "big")
                        cmap[start_cid + offset] = val.decode("utf-16-be", "replace")
                    except (OverflowError, ValueError):
                        pass
            elif m.group(4):
                dsts = re.findall(r"<([0-9A-Fa-f]+)>", m.group(4))
                for offset, dst_hex in enumerate(dsts):
                    if start_cid + offset <= end_cid:
                        try:
                            cmap[start_cid + offset] = bytes.fromhex(dst_hex).decode("utf-16-be", "replace")
                        except ValueError:
                            pass
    return cmap


def _parse_cid_widths(desc_body: bytes) -> Tuple[float, Dict[int, float]]:
    """Parse /DW and /W array from a CIDFont dictionary."""
    dw = 1000.0
    m_dw = re.search(rb"/DW\s+(-?\d+(?:\.\d+)?)", desc_body)
    if m_dw:
        dw = float(m_dw.group(1))

    widths: Dict[int, float] = {}
    m_w = re.search(rb"/W\s*\[", desc_body)
    if not m_w:
        return dw, widths

    # Balance brackets to capture nested [w1 w2 ...] forms inside /W [...]
    pos = m_w.end()
    depth = 1
    while pos < len(desc_body) and depth > 0:
        ch = desc_body[pos : pos + 1]
        if ch == b"[":
            depth += 1
        elif ch == b"]":
            depth -= 1
        pos += 1
    w_content = desc_body[m_w.end() : pos - 1].decode("latin1", "replace")
    tokens = re.findall(r"\[|\]|-?\d+(?:\.\d+)?", w_content)

    i = 0
    while i < len(tokens):
        if tokens[i] in ("[", "]"):
            i += 1
            continue
        start_cid = int(float(tokens[i]))
        i += 1
        if i >= len(tokens):
            break
        if tokens[i] == "[":
            i += 1
            cid = start_cid
            while i < len(tokens) and tokens[i] != "]":
                widths[cid] = float(tokens[i])
                cid += 1
                i += 1
            i += 1  # skip ']'
        else:
            if i + 1 < len(tokens):
                end_cid = int(float(tokens[i]))
                w_val = float(tokens[i + 1])
                for cid in range(start_cid, end_cid + 1):
                    widths[cid] = w_val
                i += 2
            else:
                break
    return dw, widths


class FontInfo:
    def __init__(
        self,
        name: str,
        is_cid: bool,
        dw: float,
        widths: Dict[int, float],
        tounicode: Dict[int, str],
        cap_height: float = 720.0,
        descent: float = -220.0,
    ):
        self.name = name
        self.is_cid = is_cid
        self.dw = dw
        self.widths = widths
        self.tounicode = tounicode
        self.cap_height = cap_height
        self.descent = descent


def _load_fonts(res_body: bytes, objs: Dict[int, bytes]) -> Dict[str, FontInfo]:
    fonts: Dict[str, FontInfo] = {}
    m_fdict = re.search(rb"/Font\s*<<(.*?)>>", res_body, re.S)
    if not m_fdict:
        # Handle indirect /Font reference
        m_fref = re.search(rb"/Font\s+(\d+)\s+0\s+R", res_body)
        if m_fref and int(m_fref.group(1)) in objs:
            fdict_bytes = objs[int(m_fref.group(1))]
        else:
            return fonts
    else:
        fdict_bytes = m_fdict.group(1)

    for m in re.finditer(rb"/([^\s/<>\[\]]+)\s+(\d+)\s+0\s+R", fdict_bytes):
        alias = m.group(1).decode("latin1")
        f_obj = objs.get(int(m.group(2)), b"")
        m_bf = re.search(rb"/BaseFont\s*/([^\s/<>\[\]]+)", f_obj)
        raw_name = m_bf.group(1).decode("latin1") if m_bf else "unknown"
        clean_name = raw_name.split("+", 1)[-1]
        is_cid = b"/Subtype/Type0" in f_obj or b"/Subtype /Type0" in f_obj

        dw = 550.0
        widths: Dict[int, float] = {}
        cap_height = 720.0
        descent = -220.0

        m_desc = re.search(rb"/DescendantFonts\s*\[\s*(\d+)\s+0\s+R", f_obj)
        if m_desc and int(m_desc.group(1)) in objs:
            desc_body = objs[int(m_desc.group(1))]
            dw, widths = _parse_cid_widths(desc_body)
            m_fd = re.search(rb"/FontDescriptor\s+(\d+)\s+0\s+R", desc_body)
            if m_fd and int(m_fd.group(1)) in objs:
                fd_body = objs[int(m_fd.group(1))]
                m_cap = re.search(rb"/CapHeight\s+(-?\d+(?:\.\d+)?)", fd_body)
                m_des = re.search(rb"/Descent\s+(-?\d+(?:\.\d+)?)", fd_body)
                if m_cap:
                    cap_height = float(m_cap.group(1))
                if m_des:
                    descent = float(m_des.group(1))

        tounicode: Dict[int, str] = {}
        m_tu = re.search(rb"/ToUnicode\s+(\d+)\s+0\s+R", f_obj)
        if m_tu and int(m_tu.group(1)) in objs:
            tu_stream = _extract_stream(objs[int(m_tu.group(1))], objs)
            if tu_stream:
                tounicode = _parse_tounicode(tu_stream)

        fonts[alias] = FontInfo(clean_name, is_cid, dw, widths, tounicode, cap_height, descent)
    return fonts


def _unescape_pdf_string(raw: bytes) -> bytes:
    """Decode PDF literal string escapes inside (...)."""
    out = bytearray()
    i = 0
    n = len(raw)
    while i < n:
        ch = raw[i]
        if ch == 0x5C and i + 1 < n:  # backslash
            nxt = raw[i + 1]
            if nxt == ord("n"):
                out.append(0x0A)
                i += 2
            elif nxt == ord("r"):
                out.append(0x0D)
                i += 2
            elif nxt == ord("t"):
                out.append(0x09)
                i += 2
            elif nxt == ord("b"):
                out.append(0x08)
                i += 2
            elif nxt == ord("f"):
                out.append(0x0C)
                i += 2
            elif nxt in (ord("("), ord(")"), ord("\\")):
                out.append(nxt)
                i += 2
            elif nxt in (0x0A, 0x0D):
                i += 2
                if nxt == 0x0D and i < n and raw[i] == 0x0A:
                    i += 1
            elif 0x30 <= nxt <= 0x37:  # octal
                oct_digits = bytes([nxt])
                i += 2
                for _ in range(2):
                    if i < n and 0x30 <= raw[i] <= 0x37:
                        oct_digits += bytes([raw[i]])
                        i += 1
                    else:
                        break
                out.append(int(oct_digits, 8) & 0xFF)
            else:
                out.append(nxt)
                i += 2
        else:
            out.append(ch)
            i += 1
    return bytes(out)


def _tokenize_content_stream(stream: bytes) -> List[Tuple[str, object]]:
    """Tokenize a PDF content stream into (kind, value) tokens."""
    tokens: List[Tuple[str, object]] = []
    i = 0
    n = len(stream)
    ws = b" \t\r\n\x00\x0c"
    delims = b"()<>[]{}/%"

    while i < n:
        ch = stream[i : i + 1]
        if ch in ws:
            i += 1
            continue
        if ch == b"%":
            while i < n and stream[i : i + 1] not in (b"\r", b"\n"):
                i += 1
            continue
        if ch == b"(":
            depth = 1
            i += 1
            start = i
            while i < n and depth > 0:
                c = stream[i]
                if c == 0x5C:  # backslash escape
                    i += 2
                    continue
                if c == ord("("):
                    depth += 1
                elif c == ord(")"):
                    depth -= 1
                i += 1
            tokens.append(("str", _unescape_pdf_string(stream[start : i - 1])))
            continue
        if ch == b"<":
            if i + 1 < n and stream[i + 1 : i + 2] == b"<":
                tokens.append(("dict_start", "<<"))
                i += 2
            else:
                i += 1
                start = i
                while i < n and stream[i : i + 1] != b">":
                    i += 1
                hex_str = re.sub(rb"\s+", b"", stream[start:i])
                if len(hex_str) % 2 == 1:
                    hex_str += b"0"
                try:
                    tokens.append(("str", bytes.fromhex(hex_str.decode("ascii"))))
                except ValueError:
                    tokens.append(("str", b""))
                i += 1
            continue
        if ch == b">":
            if i + 1 < n and stream[i + 1 : i + 2] == b">":
                tokens.append(("dict_end", ">>"))
                i += 2
            else:
                i += 1
            continue
        if ch in (b"[", b"]"):
            tokens.append(("arr", ch.decode("ascii")))
            i += 1
            continue
        if ch == b"/":
            i += 1
            start = i
            while i < n and stream[i : i + 1] not in ws and stream[i : i + 1] not in delims:
                i += 1
            tokens.append(("name", stream[start:i].decode("latin1")))
            continue

        # Number or operator keyword
        start = i
        while i < n and stream[i : i + 1] not in ws and stream[i : i + 1] not in delims:
            i += 1
        word = stream[start:i].decode("latin1")
        try:
            tokens.append(("num", float(word)))
        except ValueError:
            tokens.append(("op", word))
    return tokens


def _decode_pdf_bytes_text(raw: bytes) -> str:
    """Decode a PDF text string (UTF-16BE with BOM, UTF-8, or PDFDocEncoding/latin1)."""
    if raw.startswith(b"\xfe\xff"):
        return raw[2:].decode("utf-16-be", "replace")
    if raw.startswith(b"\xff\xfe"):
        return raw[2:].decode("utf-16-le", "replace")
    try:
        return raw.decode("utf-8")
    except UnicodeDecodeError:
        return raw.decode("latin1", "replace")


def _extract_pdf_dict_string(body: bytes, key: bytes) -> Optional[str]:
    """Extract a PDF string value (literal `(...)` or hex `<...>`) for `key` in a dict."""
    m = re.search(re.escape(key) + rb"\s*(?=[\(<])", body)
    if not m:
        return None
    pos = m.end()
    n = len(body)
    if pos >= n:
        return None

    if body[pos : pos + 1] == b"(":
        depth = 1
        pos += 1
        start = pos
        while pos < n and depth > 0:
            ch = body[pos]
            if ch == 0x5C:  # backslash escape
                pos += 2
                continue
            if ch == ord("("):
                depth += 1
            elif ch == ord(")"):
                depth -= 1
            pos += 1
        return _decode_pdf_bytes_text(_unescape_pdf_string(body[start : pos - 1]))

    if body[pos : pos + 1] == b"<" and body[pos : pos + 2] != b"<<":
        pos += 1
        start = pos
        while pos < n and body[pos : pos + 1] != b">":
            pos += 1
        hex_str = re.sub(rb"\s+", b"", body[start:pos])
        if len(hex_str) % 2 == 1:
            hex_str += b"0"
        try:
            raw = bytes.fromhex(hex_str.decode("ascii"))
        except ValueError:
            return None
        return _decode_pdf_bytes_text(raw)

    return None


def _extract_pdf_metadata(data: bytes, objs: Dict[int, bytes]) -> Dict[str, str]:
    """Extract /Title, /Author, and /Subject from the PDF /Info dictionary."""
    info_body: Optional[bytes] = None
    m_info = re.search(rb"/Info\s+(\d+)\s+\d+\s+R", data)
    if m_info:
        info_body = objs.get(int(m_info.group(1)))

    if info_body is None:
        for body in objs.values():
            if b"/StructTreeRoot" in body or b"/RoleMap" in body:
                continue
            if b"/Title" in body and (b"/Author" in body or b"/Subject" in body or b"/Creator" in body):
                info_body = body
                break

    meta: Dict[str, str] = {}
    if info_body is None:
        return meta

    for key_bytes, key_name in ((b"/Title", "title"), (b"/Author", "author"), (b"/Subject", "subject")):
        val = _extract_pdf_dict_string(info_body, key_bytes)
        if val is not None:
            meta[key_name] = val.strip()
    return meta


def _extract_pdf_uris(objs: Dict[int, bytes]) -> List[str]:
    """Extract all /URI action target strings from PDF link annotations/actions."""
    uris: List[str] = []
    for body in objs.values():
        if b"/URI" not in body:
            continue
        if not (
            b"/S/URI" in body
            or b"/S /URI" in body
            or b"/Subtype/Link" in body
            or b"/Subtype /Link" in body
        ):
            continue
        uri = _extract_pdf_dict_string(body, b"/URI")
        if uri is not None:
            uris.append(uri)
    return uris


_URI_PLACEHOLDER_RE = re.compile(r"(?:\bTODO\b|\bTBD\b|\bFIXME\b|\bexample\.com\b|\.\.\.)", re.IGNORECASE)


def _validate_uri(uri: str) -> Optional[str]:
    """Return an error reason if `uri` is not a well-formed https:// URL, else None."""
    if not uri or uri != uri.strip():
        return "empty or has leading/trailing whitespace"
    if any(ch.isspace() or ch in "<>{}\"'`" for ch in uri):
        return "contains whitespace or illegal URL characters"
    if _URI_PLACEHOLDER_RE.search(uri):
        return "contains placeholder text"
    parsed = urllib.parse.urlsplit(uri)
    if parsed.scheme != "https":
        return f"scheme must be 'https' (got {parsed.scheme!r})"
    host = parsed.hostname or ""
    if not host or "." not in host or host.startswith(".") or host.endswith("."):
        return f"invalid host {host!r}"
    return None


def _decode_and_measure(raw_bytes: bytes, font: Optional[FontInfo], tfs: float) -> Tuple[str, float, bool]:
    """Decode glyph bytes to Unicode and return (text, advance_width_in_text_space, has_notdef)."""
    if font is None:
        return raw_bytes.decode("latin1", "replace"), len(raw_bytes) * 0.5 * tfs, False

    chars: List[str] = []
    width_units = 0.0
    has_notdef = False
    if font.is_cid:
        for i in range(0, len(raw_bytes) - 1, 2):
            cid = (raw_bytes[i] << 8) | raw_bytes[i + 1]
            if cid == 0:
                has_notdef = True
            mapped = font.tounicode.get(cid, "")
            if "\ufffd" in mapped:
                has_notdef = True
            chars.append(mapped)
            width_units += font.widths.get(cid, font.dw)
    else:
        for b in raw_bytes:
            mapped = font.tounicode.get(b, chr(b))
            if "\ufffd" in mapped:
                has_notdef = True
            chars.append(mapped)
            width_units += font.widths.get(b, font.dw)
    return "".join(chars), (width_units / 1000.0) * tfs, has_notdef


def _iter_pages(objs: Dict[int, bytes]) -> List[Tuple[Tuple[float, float, float, float], Dict[str, FontInfo], List[bytes]]]:
    """Return list of (mediabox, fonts, content_streams) for every page in document order."""
    page_objs: List[Tuple[int, bytes]] = []
    # Prefer traversing /Pages -> /Kids for exact page order
    pages_root = None
    for num, body in objs.items():
        if (b"/Type /Pages" in body or b"/Type/Pages" in body) and b"/Parent" not in body:
            pages_root = num
            break

    def collect_kids(node_num: int, inherited_mb: Optional[Tuple[float, float, float, float]] = None) -> None:
        body = objs.get(node_num, b"")
        m_mb = re.search(
            rb"/MediaBox\s*\[\s*(-?\d+(?:\.\d+)?)\s+(-?\d+(?:\.\d+)?)\s+(-?\d+(?:\.\d+)?)\s+(-?\d+(?:\.\d+)?)\s*\]",
            body,
        )
        mb = tuple(float(m_mb.group(k)) for k in range(1, 5)) if m_mb else inherited_mb
        if b"/Type /Pages" in body or b"/Type/Pages" in body:
            m_kids = re.search(rb"/Kids\s*\[(.*?)\]", body, re.S)
            if m_kids:
                for kid in re.findall(rb"(\d+)\s+0\s+R", m_kids.group(1)):
                    collect_kids(int(kid), mb)
        elif b"/Type /Page" in body or b"/Type/Page" in body:
            page_objs.append((node_num, body, mb))  # type: ignore[arg-type]

    if pages_root is not None:
        collect_kids(pages_root)
    else:
        for num, body in sorted(objs.items()):
            if (b"/Type /Page" in body or b"/Type/Page" in body) and not (
                b"/Type /Pages" in body or b"/Type/Pages" in body
            ):
                m_mb = re.search(
                    rb"/MediaBox\s*\[\s*(-?\d+(?:\.\d+)?)\s+(-?\d+(?:\.\d+)?)\s+(-?\d+(?:\.\d+)?)\s+(-?\d+(?:\.\d+)?)\s*\]",
                    body,
                )
                mb = tuple(float(m_mb.group(k)) for k in range(1, 5)) if m_mb else (0.0, 0.0, 612.0, 792.0)
                page_objs.append((num, body, mb))  # type: ignore[arg-type]

    pages = []
    for _num, body, mb in page_objs:  # type: ignore[misc]
        mediabox = mb or (0.0, 0.0, 612.0, 792.0)
        res_body = body
        m_res = re.search(rb"/Resources\s+(\d+)\s+0\s+R", body)
        if m_res and int(m_res.group(1)) in objs:
            res_body = objs[int(m_res.group(1))]
        fonts = _load_fonts(res_body, objs)

        streams: List[bytes] = []
        m_carr = re.search(rb"/Contents\s*\[(.*?)\]", body, re.S)
        if m_carr:
            for ref in re.findall(rb"(\d+)\s+0\s+R", m_carr.group(1)):
                s = _extract_stream(objs.get(int(ref), b""), objs)
                if s:
                    streams.append(s)
        else:
            m_cref = re.search(rb"/Contents\s+(\d+)\s+0\s+R", body)
            if m_cref:
                s = _extract_stream(objs.get(int(m_cref.group(1)), b""), objs)
                if s:
                    streams.append(s)

        pages.append((mediabox, fonts, streams))
    return pages


def _load_tool_expected_substrings(
    tool_versions_path: Optional[Path],
    release_cards_path: Optional[Path],
) -> Dict[str, List[str]]:
    """Map PDF basename -> expected tool-version substrings from release-cards.toml + tool-versions.toml."""
    if not tool_versions_path or not release_cards_path or tomllib is None:
        return {}
    with tool_versions_path.open("rb") as fh:
        tv_data = tomllib.load(fh)
    with release_cards_path.open("rb") as fh:
        rc_data = tomllib.load(fh)

    mapping: Dict[str, List[str]] = {}
    for card in rc_data.get("cards", []):
        if not isinstance(card, dict):
            continue
        pdf_val = card.get("pdf")
        tool_key = card.get("tool_key")
        if not isinstance(pdf_val, str) or not isinstance(tool_key, str):
            continue
        entry = tv_data.get(tool_key)
        if not isinstance(entry, dict):
            continue
        expected: List[str] = []
        ver = str(entry.get("version") or "").strip()
        if ver:
            expected.append(f"v{ver}")
        cli_ver = str(entry.get("cli_version") or "").strip()
        if cli_ver:
            expected.append(f"CLI v{cli_ver}")
        if expected:
            mapping[Path(pdf_val).name] = expected
    return mapping


def _compute_page_fill(
    text_boxes: List[Tuple[int, str, float, float, float, float]],
    clip_rects: List[Tuple[int, float, float, float, float]],
    mediabox: Tuple[float, float, float, float],
) -> Optional[Dict[str, float]]:
    """Compute informational bottom-clearance and left/right column balance on page 1."""
    p1_boxes = [b for b in text_boxes if b[0] == 1]
    if not p1_boxes:
        return None

    px0, py0, px1, _py1 = mediabox
    p1_clips = [c for c in clip_rects if c[0] == 1]
    # Identify footer band: text runs strictly below all card clip containers (or within 32pt of page bottom)
    footer_cutoff = min((c[2] for c in p1_clips), default=py0 + 32.0)
    footer_boxes = [b for b in p1_boxes if b[5] <= footer_cutoff + 0.5 and b[3] < py0 + 40.0]
    body_boxes = [b for b in p1_boxes if b not in footer_boxes]
    if not body_boxes:
        return None

    footer_top = max((b[5] for b in footer_boxes), default=py0)
    body_bottom = min(b[3] for b in body_boxes)
    spare_bottom = body_bottom - footer_top

    mid_x = (px0 + px1) / 2.0
    left_bottoms = [b[3] for b in body_boxes if b[4] <= mid_x + 10.0]
    right_bottoms = [b[3] for b in body_boxes if b[2] >= mid_x - 10.0]
    left_bot = min(left_bottoms) if left_bottoms else body_bottom
    right_bot = min(right_bottoms) if right_bottoms else body_bottom
    col_delta = abs(left_bot - right_bot)

    return {
        "footer_top": footer_top,
        "body_bottom": body_bottom,
        "spare_bottom": spare_bottom,
        "left_bottom": left_bot,
        "right_bottom": right_bot,
        "col_delta": col_delta,
    }


# ---------------------------------------------------------------------------
# Audit runner
# ---------------------------------------------------------------------------

def audit_pdf(
    pdf_path: str,
    floor: float = 6.0,
    min_margin: float = 18.0,
    max_pages: int = 1,
    max_overlap: float = 0.4,
    max_clip_overflow: float = 0.5,
    allow_unknown_fonts: bool = False,
    require_metadata: bool = False,
    expected_version: Optional[str] = None,
    expected_substrings: Optional[Sequence[str]] = None,
    quiet: bool = False,
) -> bool:
    with open(pdf_path, "rb") as fh:
        data = fh.read()

    objs = _parse_objects(data)
    pages = _iter_pages(objs)
    num_pages = len(pages)

    if not quiet:
        print("\n=======================================================")
        print(f"Reference Card Usability Audit: {pdf_path}")
        print(f"Total Pages: {num_pages} (Target: {max_pages} page{'s' if max_pages != 1 else ''})")
        print("=======================================================")

    has_page_violation = num_pages == 0 or num_pages > max_pages
    if has_page_violation and not quiet:
        print(f"⚠️  PAGE VIOLATION: Document spans {num_pages} pages (expected <= {max_pages}).\n")

    results: List[Tuple[str, float, str]] = []
    # (sample, top_dist, bottom_dist, left_dist, right_dist, page_num)
    margin_records: List[Tuple[str, float, float, float, float, int]] = []
    # (page_num, text, x_left, y_bottom, x_right, y_top)
    text_boxes: List[Tuple[int, str, float, float, float, float]] = []
    # (page_num, cx0, cy0, cx1, cy1)
    all_clip_rects: List[Tuple[int, float, float, float, float]] = []
    # (page_num, edge, overflow_pt, sample)
    clip_overflows: List[Tuple[int, str, float, str]] = []
    # (page_num, sample, font_name)
    unknown_font_runs: List[Tuple[int, str, str]] = []
    # (page_num, sample, font_name)
    notdef_runs: List[Tuple[int, str, str]] = []

    identity = (1.0, 0.0, 0.0, 1.0, 0.0, 0.0)

    for page_idx, (mediabox, fonts, streams) in enumerate(pages):
        px0, py0, px1, py1 = mediabox
        ctm = identity
        clip_rect: Optional[Tuple[float, float, float, float]] = None
        gstate_stack: List[Tuple[Tuple[float, ...], Optional[Tuple[float, float, float, float]]]] = []
        path_pts: List[Tuple[float, float]] = []
        pending_clip = False
        tm = identity
        tlm = identity
        leading = 0.0
        cur_font: Optional[FontInfo] = None
        tfs = 0.0
        horiz_scale = 1.0

        for stream in streams:
            tokens = _tokenize_content_stream(stream)
            operands: List[Tuple[str, object]] = []
            in_array = False
            array_items: List[Tuple[str, object]] = []
            dict_depth = 0

            for kind, val in tokens:
                if kind == "dict_start":
                    dict_depth += 1
                    continue
                if kind == "dict_end":
                    dict_depth = max(0, dict_depth - 1)
                    continue
                if dict_depth > 0:
                    continue

                if kind == "arr":
                    if val == "[":
                        in_array = True
                        array_items = []
                    else:
                        in_array = False
                        operands.append(("array", array_items))
                    continue

                if in_array:
                    array_items.append((kind, val))
                    continue

                if kind != "op":
                    operands.append((kind, val))
                    continue

                op = str(val)
                if op == "q":
                    gstate_stack.append((ctm, clip_rect))
                elif op == "Q":
                    if gstate_stack:
                        ctm, clip_rect = gstate_stack.pop()
                elif op == "cm" and len(operands) >= 6:
                    nums = tuple(float(operands[-6 + k][1]) for k in range(6))  # type: ignore[arg-type]
                    ctm = _mat_mul(nums, ctm)
                elif op in ("m", "l") and len(operands) >= 2:
                    px = float(operands[-2][1])  # type: ignore[arg-type]
                    py = float(operands[-1][1])  # type: ignore[arg-type]
                    path_pts.append(_mat_apply(ctm, px, py))
                elif op == "c" and len(operands) >= 6:
                    for k in (0, 2, 4):
                        px = float(operands[-6 + k][1])  # type: ignore[arg-type]
                        py = float(operands[-5 + k][1])  # type: ignore[arg-type]
                        path_pts.append(_mat_apply(ctm, px, py))
                elif op in ("v", "y") and len(operands) >= 4:
                    for k in (0, 2):
                        px = float(operands[-4 + k][1])  # type: ignore[arg-type]
                        py = float(operands[-3 + k][1])  # type: ignore[arg-type]
                        path_pts.append(_mat_apply(ctm, px, py))
                elif op == "re" and len(operands) >= 4:
                    rx = float(operands[-4][1])  # type: ignore[arg-type]
                    ry = float(operands[-3][1])  # type: ignore[arg-type]
                    rw = float(operands[-2][1])  # type: ignore[arg-type]
                    rh = float(operands[-1][1])  # type: ignore[arg-type]
                    for cx, cy in ((rx, ry), (rx + rw, ry), (rx, ry + rh), (rx + rw, ry + rh)):
                        path_pts.append(_mat_apply(ctm, cx, cy))
                elif op in ("W", "W*"):
                    pending_clip = True
                elif op in ("n", "S", "s", "f", "F", "f*", "B", "B*", "b", "b*"):
                    if pending_clip and path_pts:
                        xs = [p[0] for p in path_pts]
                        ys = [p[1] for p in path_pts]
                        new_rect = (min(xs), min(ys), max(xs), max(ys))
                        if clip_rect is None:
                            clip_rect = new_rect
                        else:
                            clip_rect = (
                                max(clip_rect[0], new_rect[0]),
                                max(clip_rect[1], new_rect[1]),
                                min(clip_rect[2], new_rect[2]),
                                min(clip_rect[3], new_rect[3]),
                            )
                        all_clip_rects.append((page_idx + 1, *clip_rect))
                    pending_clip = False
                    path_pts = []
                elif op == "BT":
                    tm = identity
                    tlm = identity
                elif op == "ET":
                    pass
                elif op == "Tf" and len(operands) >= 2:
                    fname = str(operands[-2][1])
                    tfs = float(operands[-1][1])  # type: ignore[arg-type]
                    cur_font = fonts.get(fname)
                elif op == "Tz" and len(operands) >= 1:
                    horiz_scale = float(operands[-1][1]) / 100.0  # type: ignore[arg-type]
                elif op == "TL" and len(operands) >= 1:
                    leading = float(operands[-1][1])  # type: ignore[arg-type]
                elif op == "Tm" and len(operands) >= 6:
                    nums = tuple(float(operands[-6 + k][1]) for k in range(6))  # type: ignore[arg-type]
                    tm = nums
                    tlm = nums
                elif op in ("Td", "TD") and len(operands) >= 2:
                    tx = float(operands[-2][1])  # type: ignore[arg-type]
                    ty = float(operands[-1][1])  # type: ignore[arg-type]
                    if op == "TD":
                        leading = -ty
                    tlm = _mat_mul((1.0, 0.0, 0.0, 1.0, tx, ty), tlm)
                    tm = tlm
                elif op == "T*":
                    tlm = _mat_mul((1.0, 0.0, 0.0, 1.0, 0.0, -leading), tlm)
                    tm = tlm
                elif op in ("Tj", "TJ", "'", '"') and operands:
                    if op in ("'", '"'):
                        tlm = _mat_mul((1.0, 0.0, 0.0, 1.0, 0.0, -leading), tlm)
                        tm = tlm

                    trm = _mat_mul(tm, ctm)
                    scale_y = math.hypot(trm[2], trm[3])
                    eff_pt = round(abs(tfs) * scale_y, 2)

                    run_text_parts: List[str] = []
                    tx_advance = 0.0
                    has_glyph_bytes = False
                    run_has_notdef = False

                    if op == "TJ" and operands[-1][0] == "array":
                        for akind, aval in operands[-1][1]:  # type: ignore[union-attr]
                            if akind == "str":
                                if aval:
                                    has_glyph_bytes = True
                                decoded, adv, nd = _decode_and_measure(aval, cur_font, tfs)  # type: ignore[arg-type]
                                run_text_parts.append(decoded)
                                tx_advance += adv * horiz_scale
                                if nd:
                                    run_has_notdef = True
                            elif akind == "num":
                                tx_advance -= (float(aval) / 1000.0) * tfs * horiz_scale  # type: ignore[arg-type]
                    elif operands[-1][0] == "str":
                        if operands[-1][1]:
                            has_glyph_bytes = True
                        decoded, adv, nd = _decode_and_measure(operands[-1][1], cur_font, tfs)  # type: ignore[arg-type]
                        run_text_parts.append(decoded)
                        tx_advance += adv * horiz_scale
                        if nd:
                            run_has_notdef = True

                    run_text = "".join(run_text_parts).strip()
                    x0, y0 = _mat_apply(trm, 0.0, 0.0)
                    x1, y1 = _mat_apply(trm, tx_advance, 0.0)

                    # Advance text matrix for any subsequent Tj/TJ in the same BT block
                    tm = _mat_mul((1.0, 0.0, 0.0, 1.0, tx_advance, 0.0), tm)

                    font_name = cur_font.name if cur_font else "unknown"
                    if has_glyph_bytes and eff_pt > 0:
                        if cur_font is None or font_name == "unknown":
                            unknown_font_runs.append((page_idx + 1, run_text[:32] or "<unmapped>", font_name))
                        if run_has_notdef:
                            notdef_runs.append((page_idx + 1, run_text[:32] or "<.notdef>", font_name))

                    if run_text and eff_pt > 0:
                        results.append((run_text, eff_pt, font_name))

                        x_left = min(x0, x1)
                        x_right = max(x0, x1)
                        # Account for true CapHeight above baseline and Descent below baseline
                        cap_pt = ((cur_font.cap_height if cur_font else 720.0) / 1000.0) * eff_pt
                        des_pt = (abs(cur_font.descent if cur_font else -220.0) / 1000.0) * eff_pt
                        y_top = max(y0, y1) + cap_pt
                        y_bottom = min(y0, y1) - des_pt
                        top_dist = py1 - y_top
                        bottom_dist = y_bottom - py0
                        left_dist = x_left - px0
                        right_dist = px1 - x_right
                        margin_records.append(
                            (run_text[:32], top_dist, bottom_dist, left_dist, right_dist, page_idx + 1)
                        )
                        text_boxes.append((page_idx + 1, run_text[:32], x_left, y_bottom, x_right, y_top))

                        if clip_rect is not None:
                            cx0, cy0, cx1, cy1 = clip_rect
                            edge_overs = (
                                ("left", cx0 - x_left),
                                ("right", x_right - cx1),
                                ("bottom", cy0 - y_bottom),
                                ("top", y_top - cy1),
                            )
                            worst_edge, worst_over = max(edge_overs, key=lambda item: item[1])
                            if worst_over > max_clip_overflow:
                                clip_overflows.append((page_idx + 1, worst_edge, worst_over, run_text[:32]))

                operands.clear()

    # --- 1. Font Size & Embedding Audit ---
    c = Counter((pt, fname) for _, pt, fname in results)
    has_font_violations = False

    if not quiet:
        print("--- 1. Typographic Sizing & Font Embedding ---")
    for (pt, fname), count in sorted(c.items(), key=lambda x: -x[0][0]):
        samples = [text for text, p, f in results if p == pt and f == fname][:2]
        if pt < floor:
            has_font_violations = True
            status = f"⚠️ VIOLATION (< {floor} pt floor)"
        elif not allow_unknown_fonts and fname == "unknown":
            status = "⚠️ VIOLATION (unknown/unembedded font)"
        else:
            status = "✅ OK"
        if not quiet:
            print(f"{pt:5.2f} pt | {fname:28s} | {count:4d} runs | {status}")
            print(f"         Samples: {samples}")

    has_unknown_font_violations = (not allow_unknown_fonts) and len(unknown_font_runs) > 0
    has_notdef_violations = len(notdef_runs) > 0
    if not quiet:
        if has_unknown_font_violations:
            print(f"⚠️  UNKNOWN FONTS: {len(unknown_font_runs)} run(s) rendered with an unknown/unembedded font.")
        if has_notdef_violations:
            print(f"⚠️  MISSING GLYPHS (.notdef): {len(notdef_runs)} run(s) contain CID 0 / U+FFFD tofu glyphs.")
        if not has_unknown_font_violations and not has_notdef_violations:
            print("✅ Font integrity: Zero unknown fonts and zero .notdef glyphs.")

    # --- 2. Printer Margin Clearance Audit (All 4 Edges) ---
    has_margin_violations = False
    if not quiet:
        print(f"\n--- 2. Physical Printer Margin Clearance ({min_margin/72:.2f} in / {min_margin:.1f} pt Safety Zone) ---")

    if margin_records:
        edges = [
            ("Top Margin", 1),
            ("Bottom Margin", 2),
            ("Left Margin", 3),
            ("Right Margin", 4),
        ]
        for label, idx in edges:
            nearest = min(margin_records, key=lambda m: m[idx])
            val = nearest[idx]
            sample = nearest[0]
            if val < min_margin:
                has_margin_violations = True
                status = f"⚠️ CLIPPING RISK (< {min_margin:.1f} pt / {min_margin/72:.2f} in)"
            else:
                status = "✅ OK (Safe)"
            if not quiet:
                print(f"{label:14s}: {val:5.1f} pt ({val/72:4.2f} in, {val*0.3528:4.1f} mm) | {status}")
                print(f"  Nearest Element: {sample!r}")
    else:
        has_margin_violations = True
        if not quiet:
            print("⚠️  No text runs detected in PDF.")

    # --- 3. Text Overlap / Collision Detection (Full 2D Bounding-Box Check) ---
    overlaps: List[Tuple[int, float, float, str, str]] = []
    for i in range(len(text_boxes)):
        p1, t1, x1a, y1a, x1b, y1b = text_boxes[i]
        for j in range(i + 1, len(text_boxes)):
            p2, t2, x2a, y2a, x2b, y2b = text_boxes[j]
            if p1 != p2:
                continue
            ox = min(x1b, x2b) - max(x1a, x2a)
            if ox <= max_overlap:
                continue
            oy = min(y1b, y2b) - max(y1a, y2a)
            if oy > max_overlap:
                overlaps.append((p1, ox, oy, t1, t2))

    has_overlap_violations = len(overlaps) > 0
    if not quiet:
        print(f"\n--- 3. Text Overlap / Collision Detection (2D tolerance: {max_overlap:.1f} pt) ---")
        if overlaps:
            for page_num, ox, oy, t1, t2 in overlaps:
                print(f"⚠️  OVERLAP (p.{page_num}, x:{ox:.2f}pt, y:{oy:.2f}pt): {t1!r} collides with {t2!r}")
        else:
            print("✅ OK — Zero 2D text collisions detected.")

    # --- 4. Container Clip-Box Overflow Detection ---
    has_clip_violations = len(clip_overflows) > 0
    if not quiet:
        print(f"\n--- 4. Container Clip-Box Overflow Detection (tolerance: {max_clip_overflow:.1f} pt) ---")
        if clip_overflows:
            for page_num, edge, over_pt, sample in clip_overflows:
                print(f"⚠️  CLIP OVERFLOW (p.{page_num}, {edge} +{over_pt:.2f}pt): {sample!r}")
        else:
            print(f"✅ OK — Zero clip-box overflows across {len(all_clip_rects)} clipped container(s).")

    # --- 5. Embedded PDF Metadata & Version Parity ---
    check_meta = require_metadata or bool(expected_version) or bool(expected_substrings)
    metadata = _extract_pdf_metadata(data, objs)
    metadata_errors: List[str] = []
    if check_meta:
        if not metadata.get("title"):
            metadata_errors.append("missing or empty PDF /Title")
        if not metadata.get("author"):
            metadata_errors.append("missing or empty PDF /Author")
        subject = metadata.get("subject", "")
        if expected_version and expected_version not in subject:
            metadata_errors.append(
                f"PDF /Subject ({subject!r}) does not contain expected VERSION {expected_version!r}"
            )
        for sub in expected_substrings or ():
            if sub not in subject:
                metadata_errors.append(
                    f"PDF /Subject ({subject!r}) does not contain expected tool version {sub!r}"
                )

    has_metadata_violations = len(metadata_errors) > 0
    if not quiet:
        print("\n--- 5. Embedded PDF Metadata & Version Parity ---")
        if metadata:
            print(f"Title  : {metadata.get('title', '<missing>')}")
            print(f"Author : {metadata.get('author', '<missing>')}")
            print(f"Subject: {metadata.get('subject', '<missing>')}")
        else:
            print("Metadata: <none>")
        if metadata_errors:
            for err in metadata_errors:
                print(f"⚠️  METADATA VIOLATION: {err}")
        elif check_meta:
            print("✅ OK — Metadata /Title, /Author, and /Subject version strings verified.")
        else:
            print("ℹ️  Metadata parity not strictly enforced (pass --version-file / --check-metadata to enforce).")

    # --- 6. PDF Hyperlink (/URI) Hygiene ---
    uris = _extract_pdf_uris(objs)
    bad_uris: List[Tuple[str, str]] = []
    for uri in uris:
        reason = _validate_uri(uri)
        if reason is not None:
            bad_uris.append((uri, reason))
    has_uri_violations = len(bad_uris) > 0
    if not quiet:
        print(f"\n--- 6. Hyperlink (/URI) Hygiene ({len(uris)} link(s)) ---")
        if bad_uris:
            for uri, reason in bad_uris:
                print(f"⚠️  BAD URI: {uri!r} — {reason}")
        else:
            print(f"✅ OK — All {len(uris)} link(s) are valid HTTPS URLs.")

    # --- 7. Informational Page-Fill & Column Balance ---
    page_fill = _compute_page_fill(text_boxes, all_clip_rects, pages[0][0]) if pages else None
    if not quiet and page_fill is not None:
        print("\n--- 7. Page Fill & Column Balance (Informational) ---")
        spare = page_fill["spare_bottom"]
        print(
            f"Bottom clearance above footer : {spare:5.1f} pt ({spare/72:4.2f} in) "
            f"[body bottom: {page_fill['body_bottom']:.1f} pt, footer top: {page_fill['footer_top']:.1f} pt]"
        )
        print(
            f"Column bottom balance (L vs R): Δ {page_fill['col_delta']:4.1f} pt "
            f"(L: {page_fill['left_bottom']:.1f} pt, R: {page_fill['right_bottom']:.1f} pt)"
        )

    passed = not (
        has_font_violations
        or has_unknown_font_violations
        or has_notdef_violations
        or has_page_violation
        or has_margin_violations
        or has_overlap_violations
        or has_clip_violations
        or has_metadata_violations
        or has_uri_violations
    )

    if quiet:
        min_pt = min((pt for _, pt, _ in results), default=0.0)
        min_t = min((m[1] for m in margin_records), default=0.0)
        min_b = min((m[2] for m in margin_records), default=0.0)
        min_l = min((m[3] for m in margin_records), default=0.0)
        min_r = min((m[4] for m in margin_records), default=0.0)
        mark = "✓" if passed else "✗"
        status_str = "PASS" if passed else "FAIL"
        spare_str = f" | spare:{page_fill['spare_bottom']:.1f}pt" if page_fill is not None else ""
        print(
            f"{mark} {pdf_path}: {num_pages}p | min font {min_pt:.2f}pt (≥{floor:.1f}) "
            f"| margins T:{min_t:.1f} B:{min_b:.1f} L:{min_l:.1f} R:{min_r:.1f}pt (≥{min_margin:.1f}) "
            f"| overlaps:{len(overlaps)} clips:{len(clip_overflows)} links:{len(uris)}{spare_str} [{status_str}]"
        )
        if not passed:
            if has_page_violation:
                print(f"   - Page count {num_pages} exceeds target {max_pages}")
            if has_font_violations:
                bad_fonts = sorted({(pt, fn) for _, pt, fn in results if pt < floor})
                print(f"   - Sub-floor fonts (< {floor:.1f}pt): {bad_fonts}")
            if has_unknown_font_violations:
                print(f"   - Unknown/unembedded font runs: {len(unknown_font_runs)}")
            if has_notdef_violations:
                print(f"   - Missing-glyph (.notdef) runs: {len(notdef_runs)}")
            if has_margin_violations and margin_records:
                for label, idx in [("Top", 1), ("Bottom", 2), ("Left", 3), ("Right", 4)]:
                    nearest = min(margin_records, key=lambda m: m[idx])
                    if nearest[idx] < min_margin:
                        print(f"   - {label} margin {nearest[idx]:.1f}pt < {min_margin:.1f}pt ({nearest[0]!r})")
            if has_overlap_violations:
                for page_num, ox, oy, t1, t2 in overlaps:
                    print(f"   - Text collision (p.{page_num}, x:{ox:.2f}pt, y:{oy:.2f}pt): {t1!r} <-> {t2!r}")
            if has_clip_violations:
                for page_num, edge, over_pt, sample in clip_overflows:
                    print(f"   - Clip-box overflow (p.{page_num}, {edge} +{over_pt:.2f}pt): {sample!r}")
            if has_metadata_violations:
                for err in metadata_errors:
                    print(f"   - Metadata: {err}")
            if has_uri_violations:
                for uri, reason in bad_uris:
                    print(f"   - Bad URI {uri!r}: {reason}")
        return passed

    print("-------------------------------------------------------")
    if passed:
        print(
            "✅ RESULT: PASSED — Complies with font floor, font integrity, page count, "
            "4-edge margins, zero overlaps, zero clip overflows, metadata, and link hygiene."
        )
        return True

    print("❌ RESULT: FAILED Usability Checks:")
    if has_font_violations:
        print(f"   - Text drops below the {floor} pt physical legibility floor.")
    if has_unknown_font_violations:
        print(f"   - Detected {len(unknown_font_runs)} run(s) using an unknown/unembedded font.")
    if has_notdef_violations:
        print(f"   - Detected {len(notdef_runs)} run(s) containing missing (.notdef) glyphs.")
    if has_margin_violations:
        print(f"   - Text is within the {min_margin:.1f} pt ({min_margin/72:.2f} in) printer hardware gripper/clipping zone.")
    if has_page_violation:
        print(f"   - Document spans {num_pages} pages (expected <= {max_pages}).")
    if has_overlap_violations:
        print(f"   - Detected {len(overlaps)} 2D text collision(s) (> {max_overlap:.1f} pt overlap).")
    if has_clip_violations:
        print(f"   - Detected {len(clip_overflows)} clip-box overflow(s) (> {max_clip_overflow:.1f} pt).")
    if has_metadata_violations:
        for err in metadata_errors:
            print(f"   - Metadata error: {err}")
    if has_uri_violations:
        print(f"   - Detected {len(bad_uris)} malformed or non-HTTPS /URI link(s).")
    return False


def main(argv: Optional[Sequence[str]] = None) -> None:
    parser = argparse.ArgumentParser(description="Audit PDF fonts, page count, 4-edge margins, clips, metadata, and links.")
    parser.add_argument(
        "pdfs",
        nargs="*",
        default=["pdfs/agy-ide-card.pdf"],
        help="Path(s) to PDF file(s) to audit",
    )
    parser.add_argument("--floor", type=float, default=6.0, help="Minimum font size in points (default: 6.0)")
    parser.add_argument(
        "--min-margin",
        type=float,
        default=18.0,
        help="Minimum printer margin in points on all 4 edges (default: 18.0 pt / 0.25 in)",
    )
    parser.add_argument("--max-pages", type=int, default=1, help="Maximum allowed pages (default: 1)")
    parser.add_argument(
        "--max-overlap",
        type=float,
        default=0.4,
        help="Maximum tolerated 2D text-run overlap in points (default: 0.4 pt)",
    )
    parser.add_argument(
        "--max-clip-overflow",
        type=float,
        default=0.5,
        help="Maximum tolerated text overflow beyond active clip rect in points (default: 0.5 pt)",
    )
    parser.add_argument(
        "--allow-unknown-fonts",
        action="store_true",
        help="Do not fail when a PDF contains unknown/unembedded font runs",
    )
    parser.add_argument(
        "--check-metadata",
        action="store_true",
        help="Require non-empty PDF /Title and /Author metadata",
    )
    parser.add_argument(
        "--expected-version",
        default=None,
        help="Require PDF /Subject to contain this exact version string (e.g. v2026.12.30)",
    )
    parser.add_argument(
        "--version-file",
        type=Path,
        default=None,
        help="Read expected version string from file (e.g. VERSION) and verify in PDF /Subject",
    )
    parser.add_argument(
        "--tool-versions",
        type=Path,
        default=None,
        help="Path to tool-versions.toml (used with --release-cards to verify tool versions in PDF /Subject)",
    )
    parser.add_argument(
        "--release-cards",
        type=Path,
        default=None,
        help="Path to release-cards.toml mapping PDF filenames to tool_key entries",
    )
    parser.add_argument("-q", "--quiet", action="store_true", help="Print compact one-line summary per PDF")
    args = parser.parse_args(argv)

    expected_version = args.expected_version
    if args.version_file is not None:
        expected_version = args.version_file.read_text(encoding="utf-8").strip()

    tool_substrings_map = _load_tool_expected_substrings(args.tool_versions, args.release_cards)

    all_passed = True
    for pdf in args.pdfs:
        expected_subs = tool_substrings_map.get(Path(pdf).name)
        if not audit_pdf(
            pdf,
            floor=args.floor,
            min_margin=args.min_margin,
            max_pages=args.max_pages,
            max_overlap=args.max_overlap,
            max_clip_overflow=args.max_clip_overflow,
            allow_unknown_fonts=args.allow_unknown_fonts,
            require_metadata=args.check_metadata or bool(expected_version) or bool(expected_subs),
            expected_version=expected_version,
            expected_substrings=expected_subs,
            quiet=args.quiet,
        ):
            all_passed = False
    sys.exit(0 if all_passed else 1)


if __name__ == "__main__":
    main()
