INK="#0b0b0b"; SEC="#52514e"; MUT="#8a897f"; GRID="#e8e7e2"; SURF="#fcfcfb"
NAMED="#9aa3ad"; ACC="#d1490f"
F="font-family='-apple-system,Segoe UI,Helvetica,Arial,sans-serif'"

def hbars(fname,title,rows,maxv,unit='',note=None,fmt=lambda v:f"{v}"):
    # rows: (label, value, color)
    w=760; bh=20; gap=9; top=64; left=225; right=80
    h=top+len(rows)*(bh+gap)+(38 if note else 16)
    s=[f"<svg xmlns='http://www.w3.org/2000/svg' width='{w}' height='{h}' viewBox='0 0 {w} {h}'>",
       f"<rect width='{w}' height='{h}' fill='{SURF}'/>",
       f"<text x='24' y='32' {F} font-size='16' font-weight='700' fill='{INK}'>{title}</text>"]
    for gx in range(5):
        gv=maxv*gx/4; xx=left+(w-left-right)*gx/4
        s.append(f"<line x1='{xx:.0f}' y1='{top-6}' x2='{xx:.0f}' y2='{h-(30 if note else 10)}' stroke='{GRID}'/>")
        s.append(f"<text x='{xx:.0f}' y='{top-12}' {F} font-size='10' fill='{MUT}' text-anchor='middle'>{fmt(round(gv,2))}{unit}</text>")
    for i,(lab,v,c) in enumerate(rows):
        y=top+i*(bh+gap); bl=(w-left-right)*v/maxv
        lc=INK if c==NAMED else ACC
        s.append(f"<text x='{left-10}' y='{y+bh*0.72:.0f}' {F} font-size='12' fill='{lc}' text-anchor='end'>{lab}</text>")
        s.append(f"<rect x='{left}' y='{y}' width='{max(bl,1):.1f}' height='{bh}' rx='3' fill='{c}'/>")
        s.append(f"<text x='{left+max(bl,1)+7:.1f}' y='{y+bh*0.72:.0f}' {F} font-size='11' fill='{SEC}'>{fmt(v)}{unit}</text>")
    if note: s.append(f"<text x='24' y='{h-10}' {F} font-size='10.5' fill='{MUT}'>{note}</text>")
    s.append("</svg>"); open(fname,'w').write("\n".join(s))

low=[("Nvidia",0.010),("Meta",0.010),("Qualcomm",0.015),("Ford",0.021),("SK Hynix",0.023),
     ("Intel",0.028),("Micron",0.030),("Cisco",0.031),("Texas Instruments",0.039),("Boston Scientific",0.039)]
high=[("Network equipment maker",0.123),("Global automaker",0.130),("Global automaker",0.132),
      ("Telecom equipment maker",0.145),("Global automaker",0.147),("Enterprise software giant",0.168),
      ("Payments network",0.176),("Global payments network",0.187),("Wall Street bank",0.195),("Major U.S. bank",0.269)]
rows=[(l,v,NAMED) for l,v in low]+[(l,v,ACC) for l,v in high]
hbars("fig_labs_company.svg","Flags per patent: 10 lowest vs. 10 highest companies",rows,0.30,
      note="Companies with 140+ grants, Jun 2025 – Apr 2026; narrowness judged per technology area. Named = lowest flag rates. Highest are described, not named.",fmt=lambda v:f"{v:.2f}" if isinstance(v,float) else str(v))

sec=[("Banking & Payments",15.1),("All other technology areas",12.3),("Automotive",9.9),("Consumer Electronics",8.8),
     ("Telecom & Networking",7.5),("Software & Internet",6.6),("Semiconductors",3.9),("Medical Devices",3.5)]
hbars("fig_labs_industry.svg","Top-decile-long claim rate, by industry",[(l,v,NAMED if v<14 else ACC) for l,v in sec],20,unit="%",
      note="Share of patents whose broadest claim exceeds its own technology area's flag line (265–462 words) — the longest decile of litigated claims in that field.")

yrs=[("2005",138),("2010",165),("2015",181),("2020",187),("2025",188)]
hbars("fig_labs_year.svg","Median words in claim 1, by grant year",[(l,v,NAMED) for l,v in yrs],200,
      note="2% sample per year, same technology filter. Longer claim = narrower patent.")

dv=[("Clear divided-infringement defect",1.3,ACC),("Borderline",2.2,NAMED),("Study-wide extreme-length rate, for scale",10.9,NAMED)]
hbars("fig_labs_method.svg","Unenforceable-by-design rate, sampled method claims",dv,14,unit="%",
      note="1,500-claim random sample of 147,530 independent method claims; 95% CI on the clear rate: 0.8% – 2.0%.")
print("4 labs figures written")
