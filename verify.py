#!/usr/bin/env python3
"""Portfolio-added static verification; native applications are not executed."""
import csv,json,re,xml.etree.ElementTree as ET
from pathlib import Path
root=Path(__file__).resolve().parent
n=0
for p in sorted(root.rglob("*")):
    if not p.is_file() or ".git" in p.parts: continue
    if p.suffix==".json":
        json.loads(p.read_text());n+=1
    elif p.suffix==".csv":
        with p.open(encoding="utf-8",newline="") as f: assert list(csv.reader(f)),p
        n+=1
    elif p.suffix in {".bpmn",".rmp",".dtsx"}:
        t=ET.parse(p);n+=1
        if p.suffix==".bpmn":
            ids={e.get("id") for e in t.iter() if e.get("id")}
            for e in t.iter():
                if e.tag.rsplit("}",1)[-1]=="sequenceFlow":
                    for a in ("sourceRef","targetRef"): assert e.get(a) in ids,(p,e.get(a))
    elif p.suffix==".md":
        for target in re.findall(r"\]\(([^)]+)\)",p.read_text()):
            if not target.startswith(("https:","http:","#")):
                assert (p.parent/target.split("#")[0]).is_file(),(p,target)
        n+=1
print(root.name,n,"static checks passed; native tools not rerun.")
