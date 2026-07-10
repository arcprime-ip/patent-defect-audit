"""Regenerate fig_final_company.svg and fig_final_scatter.svg from final_company.csv.

final_company.csv carries PRECISION-CORRECTED figures (audited precisions applied:
whereby x0.59, adapted-to x0.49, closed x0.16, negatives verified-only), with
narrowness flagged against each patent's own technology-area asserted p90
(265-462 words; see SENSITIVITY_segmented_thresholds.md):
  pct_narrow       = % narrowness-flagged (broadest claim > area p90)
  flags_per_patent = expected verified flags per patent (segmented narrowness + defects)
  *_flat311 columns retain the initial release's single-threshold figures
Run from the blog/ directory: python3 mkcharts_final.py
"""
import csv, math

INK = "#0b0b0b"; SEC = "#52514e"; MUT = "#8a897f"; GRID = "#e8e7e2"; SURF = "#fcfcfb"
NAMED = "#9aa3ad"; ACC = "#d1490f"; DANGER = "#fbe9e2"
F = "font-family='-apple-system,Segoe UI,Helvetica,Arial,sans-serif'"

rows = [dict(r) for r in csv.DictReader(open('final_company.csv'))]
rows.sort(key=lambda r: float(r['flags_per_patent']))
low = rows[:10]; high = rows[-10:]



def hbars(fname, title, rws, ticks, fmt):
    maxv = ticks[-1]; w = 760; bh = 20; gap = 9; top = 64; left = 225; right = 80
    h = top + len(rws) * (bh + gap) + 16
    s = [f"<svg xmlns='http://www.w3.org/2000/svg' width='{w}' height='{h}' viewBox='0 0 {w} {h}'>",
         f"<rect width='{w}' height='{h}' fill='{SURF}'/>",
         f"<text x='24' y='32' {F} font-size='16' font-weight='700' fill='{INK}'>{title}</text>"]
    for gv in ticks:
        xx = left + (w - left - right) * gv / maxv
        s.append(f"<line x1='{xx:.0f}' y1='{top-6}' x2='{xx:.0f}' y2='{h-10}' stroke='{GRID}'/>")
        s.append(f"<text x='{xx:.0f}' y='{top-12}' {F} font-size='10' fill='{MUT}' text-anchor='middle'>{fmt(gv)}</text>")
    for i, (lab, v, c) in enumerate(rws):
        y = top + i * (bh + gap); bl = (w - left - right) * v / maxv
        lc = INK if c == NAMED else ACC
        s.append(f"<text x='{left-10}' y='{y+bh*0.72:.0f}' {F} font-size='12' fill='{lc}' text-anchor='end'>{lab}</text>")
        s.append(f"<rect x='{left}' y='{y}' width='{max(bl,1):.1f}' height='{bh}' rx='3' fill='{c}'/>")
        s.append(f"<text x='{left+max(bl,1)+7:.1f}' y='{y+bh*0.72:.0f}' {F} font-size='11' fill='{SEC}'>{fmt(v)}</text>")
    s.append("</svg>"); open(fname, 'w').write("\n".join(s))


fmt_pct = lambda v: (f"{v:.1f}".rstrip('0').rstrip('.') + "%")
rws = [(r['company'], 100 * float(r['flags_per_patent']), NAMED) for r in low] + \
      [(r['company'], 100 * float(r['flags_per_patent']), ACC) for r in high]
hbars("fig_final_company.svg",
      "Flag rate (verified flags per 100 patents): 10 lowest vs. 10 highest companies",
      rws, [0, 10, 20, 30], fmt_pct)

# ---- 2D scatter: x = median broadest words (narrowness), y = verified defect-flag rate % ----
SECTOR_COLOR = {'Software/Internet': "#2a78d6", 'Semiconductors/Hardware': "#1baf7a",
                'Fintech/Financial': "#e34948", 'Consumer Electronics': "#eda100",
                'Automotive': "#008300", 'Telecom/Networking': "#4a3aa7", 'Medical Devices': "#e87ba4"}
GOOD = {'Nvidia': (6, 4), 'Meta': (6, -6), 'Qualcomm': (6, 12), 'Apple': (6, -6), 'TSMC': (6, 4),
        'Intel': (6, 14), 'SK Hynix': (6, -8), 'Ford': (6, 14)}
BADL = {'Telecom equipment maker': (6, 4), 'Surgical robotics maker': (6, -4),
        'Orthopedic device maker': (6, 12), 'Cardio device maker': (6, 4),
        'Global payments network': (6, -4), 'Payments network': (-6, -8),
        'Major U.S. bank': (6, 4), 'Wall Street bank': (6, -6),
        'Enterprise software giant': (6, 4), 'Enterprise software maker': (6, 12)}

w, hh = 780, 520; left = 70; right = 175; top = 64; bottom = 88
pw = w - left - right; ph = hh - top - bottom
xmin, xmax = 100, 275; ymin, ymax = 0, 12
XT, YT = 200, 3.8   # danger thresholds: >200 words AND >2x market-average verified defect rate (1.9%)

s = [f"<svg xmlns='http://www.w3.org/2000/svg' width='{w}' height='{hh}' viewBox='0 0 {w} {hh}'>",
     f"<rect width='{w}' height='{hh}' fill='{SURF}'/>",
     f"<text x='28' y='34' {F} font-size='18' font-weight='700' fill='{INK}'>Two failure modes — and the danger zone where they meet</text>"]
dx = left + pw * (XT - xmin) / (xmax - xmin); dy = top + ph - ph * YT / ymax
s.append(f"<rect x='{dx:.0f}' y='{top}' width='{left+pw-dx:.0f}' height='{dy-top:.0f}' fill='{DANGER}'/>")
s.append(f"<text x='{left+pw-8:.0f}' y='{top+20}' {F} font-size='12' font-weight='700' fill='#c1121f' text-anchor='end'>DANGER ZONE</text>")
s.append(f"<text x='{left+pw-8:.0f}' y='{top+36}' {F} font-size='10.5' fill='#c1121f' text-anchor='end'>narrow claims + defect flags</text>")
s.append(f"<line x1='{dx:.0f}' y1='{top}' x2='{dx:.0f}' y2='{top+ph}' stroke='#c1121f' stroke-dasharray='5 4' stroke-width='1.2'/>")
s.append(f"<line x1='{left}' y1='{dy:.0f}' x2='{left+pw}' y2='{dy:.0f}' stroke='#c1121f' stroke-dasharray='5 4' stroke-width='1.2'/>")
for gx in range(100, 276, 25):
    x = left + pw * (gx - xmin) / (xmax - xmin)
    s.append(f"<line x1='{x:.0f}' y1='{top}' x2='{x:.0f}' y2='{top+ph}' stroke='{GRID}'/>")
    if gx % 50 == 0:
        s.append(f"<text x='{x:.0f}' y='{top+ph+18}' {F} font-size='11' fill='{MUT}' text-anchor='middle'>{gx}</text>")
for gy in range(0, 13, 3):
    y = top + ph - ph * gy / ymax
    s.append(f"<line x1='{left}' y1='{y:.0f}' x2='{left+pw}' y2='{y:.0f}' stroke='{GRID}'/>")
    s.append(f"<text x='{left-8}' y='{y+4:.0f}' {F} font-size='11' fill='{MUT}' text-anchor='end'>{gy}%</text>")
for p in rows:
    xv = float(p['med_words']); yv = min(float(p['pct_defect_flags']), ymax)
    x = left + pw * (xv - xmin) / (xmax - xmin); y = top + ph - ph * yv / ymax
    rr = max(5, min(16, math.sqrt(int(p['n'])) / 6))
    c = SECTOR_COLOR.get(p['sector'], MUT)
    s.append(f"<circle cx='{x:.1f}' cy='{y:.1f}' r='{rr:.1f}' fill='{c}' fill-opacity='0.78' stroke='{SURF}' stroke-width='2'/>")
    nm = p['company']
    if nm in GOOD:
        dx2, dy2 = GOOD[nm]
        s.append(f"<text x='{x+rr+dx2:.1f}' y='{y+dy2:.1f}' {F} font-size='11' font-weight='600' fill='{INK}'>{nm}</text>")
    elif nm in BADL:
        dx2, dy2 = BADL[nm]
        anch = 'end' if dx2 < 0 else 'start'
        xoff = x - rr + dx2 if dx2 < 0 else x + rr + dx2
        s.append(f"<text x='{xoff:.1f}' y='{y+dy2:.1f}' {F} font-size='11' font-style='italic' fill='{SEC}' text-anchor='{anch}'>{nm}</text>")
s.append(f"<text x='{left+pw/2:.0f}' y='{hh-40}' {F} font-size='12' fill='{SEC}' text-anchor='middle'>Median words in the broadest claim → (longer = narrower coverage)</text>")
s.append(f"<text x='20' y='{top+ph/2:.0f}' {F} font-size='12' fill='{SEC}' transform='rotate(-90 20 {top+ph/2:.0f})' text-anchor='middle'>% of patents with a verified defect flag</text>")
ly = top + 44
for nm, c in SECTOR_COLOR.items():
    s.append(f"<circle cx='{left+pw+18}' cy='{ly+5}' r='6' fill='{c}'/>")
    s.append(f"<text x='{left+pw+30}' y='{ly+9}' {F} font-size='11' fill='{SEC}'>{nm}</text>")
    ly += 22
s.append(f"<text x='{left+pw+18}' y='{ly+16}' {F} font-size='11' fill='{MUT}'>Bubble area ∝ patents (140+).</text>")
s.append(f"<text x='{left+pw+18}' y='{ly+30}' {F} font-size='11' fill='{MUT}'>Named = strong drafting.</text>")
s.append(f"<text x='28' y='{hh-14}' {F} font-size='11' fill='{MUT}'>Danger zone: median broadest claim over 200 words (beyond the asserted median of every technology area but fintech) AND verified defect-flag rate above 3.8% — double the market average.</text>")
s.append("</svg>"); open('fig_final_scatter.svg', 'w').write("\n".join(s))

inzone = [r['company'] for r in rows if float(r['med_words']) > XT and float(r['pct_defect_flags']) > YT]
print("danger zone occupants:", inzone)
print("lowest:", low[0]['company'], 100 * float(low[0]['flags_per_patent']))
print("highest:", high[-1]['company'], 100 * float(high[-1]['flags_per_patent']))
print("spread: %.1fx" % (float(high[-1]['flags_per_patent']) / float(low[0]['flags_per_patent'])))
