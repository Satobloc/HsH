#!/usr/bin/env python3
from pathlib import Path
import importlib.util, json, tempfile, sys
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location("mysearch_hopper",HERE/"archive_math_hopper.py")
hopper=importlib.util.module_from_spec(spec);sys.modules[spec.name]=hopper;spec.loader.exec_module(hopper)
from mysearch_math_structural import extract_math, compare
sample=r"plain x=2\nInline $B=3/(4\\pi)$ and display \\[y^2=x^2+1\\]"
found=extract_math(sample)
assert any("B=3" in raw for _,_,raw in found),found
assert any("y^2" in raw for _,_,raw in found),found
with tempfile.TemporaryDirectory() as td:
 root=Path(td)/"source";out=Path(td)/"out";root.mkdir()
 (root/"notes.md").write_text(sample,encoding="utf-8")
 hopper.scan([root],out,25_000_000,0,[])
 rows=[json.loads(x) for x in (out/"CANDIDATES.jsonl").read_text().splitlines()]
 assert len(rows)>=2,rows
 assert all(x["math"]=="NOT_RUN" and x["lean"]=="NOT_RUN" for x in rows)
assert compare("x+1","1+x").relation=="ALGEBRAICALLY-EQUIVALENT"
print("PASS: Mysearch math extraction/hopper/structural tests")
