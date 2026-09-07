#!/usr/bin/env python3
"""
audit_card_fonts.py — Audit PDF typography and physical printer margin usability.

Verifies:
1. Font Size Legibility Floor: Ensures no text drops below the minimum legible floor (default: 6.0 pt).
2. Printer Hardware Margin Clearance: Ensures no text falls inside office/laser printer unprintable
   hardware gripper margins (Brother, HP, Canon minimum: 0.25 in / 18.0 pt).
3. Page Count: Confirms the cheat sheet strictly fits on exactly 1 page.

Usage:
    python3 audit_card_fonts.py [pdf_path] [--floor FLOAT] [--min-margin FLOAT]
"""

import sys
import math
import argparse
from collections import Counter
import pypdf

def audit_pdf(pdf_path: str, floor: float = 6.0, min_margin: float = 18.0) -> bool:
    reader = pypdf.PdfReader(pdf_path)
    num_pages = len(reader.pages)
    print(f"\n=======================================================")
    print(f"Reference Card Usability Audit: {pdf_path}")
    print(f"Total Pages: {num_pages} (Target: 1 page)")
    print(f"=======================================================")
    
    has_page_violation = False
    if num_pages > 1:
        print(f"⚠️  PAGE VIOLATION: Document spans {num_pages} pages! Cheat sheets must fit on 1 page.\n")
        has_page_violation = True
    
    results = []
    margin_records = []
    
    for page_idx, page in enumerate(reader.pages):
        page_w = float(page.mediabox.width)
        page_h = float(page.mediabox.height)
        
        def visitor(text, cm, tm, font_dict, font_size):
            if text.strip():
                # Font scale factor
                scale_y = math.sqrt(tm[2]**2 + tm[3]**2)
                eff_pt = round(scale_y * font_size, 2)
                raw_fname = str(font_dict.get('/BaseFont', 'unknown')) if font_dict else 'unknown'
                fname = raw_fname.split('+')[-1]
                results.append((text.strip(), eff_pt, fname))
                
                # Coordinate transformation in device space: M = cm x tm
                x_dev = cm[0] * tm[4] + cm[2] * tm[5] + cm[4]
                y_dev = cm[1] * tm[4] + cm[3] * tm[5] + cm[5]
                top_dist = page_h - y_dev
                bottom_dist = y_dev
                left_dist = x_dev
                margin_records.append((text.strip()[:30], top_dist, bottom_dist, left_dist, page_idx + 1))
                
        page.extract_text(visitor_text=visitor)
        
    # --- 1. Font Size Audit ---
    print("--- 1. Typographic Sizing Hierarchy ---")
    c = Counter((pt, fname) for _, pt, fname in results)
    has_font_violations = False
    
    for (pt, fname), count in sorted(c.items(), key=lambda x: -x[0][0]):
        samples = [text for text, p, f in results if p == pt and f == fname][:2]
        status = "✅ OK"
        if pt < floor:
            status = f"⚠️ VIOLATION (< {floor} pt floor)"
            has_font_violations = True
        print(f"{pt:5.2f} pt | {fname:22s} | {count:4d} chars | {status}")
        print(f"         Samples: {samples}")

    # --- 2. Printer Margin Clearance Audit ---
    print("\n--- 2. Physical Printer Margin Clearance (0.25 in / 18 pt Safety Zone) ---")
    min_top = min(m[1] for m in margin_records) if margin_records else 0
    min_bottom = min(m[2] for m in margin_records) if margin_records else 0
    min_left = min(m[3] for m in margin_records) if margin_records else 0
    
    top_sample = next(m[0] for m in margin_records if m[1] == min_top) if margin_records else ""
    bottom_sample = next(m[0] for m in margin_records if m[2] == min_bottom) if margin_records else ""
    left_sample = next(m[0] for m in margin_records if m[3] == min_left) if margin_records else ""
    
    has_margin_violations = False
    
    for label, val, sample in [
        ("Top Margin", min_top, top_sample),
        ("Bottom Margin", min_bottom, bottom_sample),
        ("Left Margin", min_left, left_sample)
    ]:
        status = "✅ OK (Safe)"
        if val < min_margin:
            status = f"⚠️ CLIPPING RISK (< {min_margin:.1f} pt / {min_margin/72:.2f} in)"
            has_margin_violations = True
        print(f"{label:14s}: {val:5.1f} pt ({val/72:4.2f} in, {val*0.3528:4.1f} mm) | {status}")
        print(f"  Nearest Element: {sample!r}")

    print("-------------------------------------------------------")
    passed = not (has_font_violations or has_page_violation or has_margin_violations)
    if passed:
        print("✅ RESULT: PASSED — Complies with font floor, page count, and printer margins.")
        return True
    else:
        print("❌ RESULT: FAILED Usability Checks:")
        if has_font_violations:
            print(f"   - Text drops below the {floor} pt physical legibility floor.")
        if has_margin_violations:
            print(f"   - Text is within the {min_margin:.1f} pt ({min_margin/72:.2f} in) printer hardware gripper/clipping zone.")
        if has_page_violation:
            print(f"   - Document exceeds 1 page.")
        return False

def main():
    parser = argparse.ArgumentParser(description="Audit PDF fonts and printer margin usability.")
    parser.add_argument("pdf", nargs="?", default="pdfs/agy-ide-card.pdf", help="Path to PDF file to audit")
    parser.add_argument("--floor", type=float, default=6.0, help="Minimum font size in points (default: 6.0)")
    parser.add_argument("--min-margin", type=float, default=18.0, help="Minimum printer margin in points (default: 18.0 pt / 0.25 in)")
    args = parser.parse_args()
    
    success = audit_pdf(args.pdf, floor=args.floor, min_margin=args.min_margin)
    sys.exit(0 if success else 1)

if __name__ == "__main__":
    main()
