#!/usr/bin/env python3
"""
audit_card_fonts.py — Audit PDF typography and verify compliance with printable card usability standards.

Usage:
    python3 audit_card_fonts.py [pdf_path] [--floor FLOAT]
"""

import sys
import math
import argparse
from collections import Counter
import pypdf

def audit_pdf_fonts(pdf_path: str, floor: float = 6.0) -> bool:
    reader = pypdf.PdfReader(pdf_path)
    num_pages = len(reader.pages)
    print(f"\n=======================================================")
    print(f"Font Usability Audit: {pdf_path}")
    print(f"Total Pages: {num_pages} (Target: 1 page)")
    print(f"=======================================================")
    
    if num_pages > 1:
        print(f"⚠️  WARNING: Document spans {num_pages} pages! Printable cheat sheets should fit on exactly 1 page.\n")
    
    results = []
    def visitor(text, cm, tm, font_dict, font_size):
        if text.strip():
            # tm is (a, b, c, d, e, f). Vertical scaling factor is sqrt(c^2 + d^2)
            scale_y = math.sqrt(tm[2]**2 + tm[3]**2)
            eff_pt = round(scale_y * font_size, 2)
            raw_fname = str(font_dict.get('/BaseFont', 'unknown')) if font_dict else 'unknown'
            fname = raw_fname.split('+')[-1]
            results.append((text.strip(), eff_pt, fname))
            
    for page in reader.pages:
        page.extract_text(visitor_text=visitor)
        
    c = Counter((pt, fname) for _, pt, fname in results)
    has_violations = False
    
    for (pt, fname), count in sorted(c.items(), key=lambda x: -x[0][0]):
        samples = [text for text, p, f in results if p == pt and f == fname][:2]
        status = "✅ OK"
        if pt < floor:
            status = f"⚠️ VIOLATION (< {floor} pt floor)"
            has_violations = True
        print(f"{pt:5.2f} pt | {fname:22s} | {count:4d} chars | {status}")
        print(f"         Samples: {samples}")

    print("-------------------------------------------------------")
    if has_violations:
        print(f"❌ RESULT: FAILED — Card contains text below the {floor} pt legibility floor!")
        print("   Recommendation: Increase base font size (target 6.5–7.2 pt for body) and prune verbose text.")
        return False
    else:
        print(f"✅ RESULT: PASSED — All elements comply with the {floor} pt legibility floor.")
        return True

def main():
    parser = argparse.ArgumentParser(description="Audit PDF font sizes for cheat sheet usability.")
    parser.add_argument("pdf", nargs="?", default="pdfs/agy-card.pdf", help="Path to PDF file to audit")
    parser.add_argument("--floor", type=float, default=6.0, help="Minimum font size in points (default: 6.0)")
    args = parser.parse_args()
    
    success = audit_pdf_fonts(args.pdf, floor=args.floor)
    sys.exit(0 if success else 1)

if __name__ == "__main__":
    main()
