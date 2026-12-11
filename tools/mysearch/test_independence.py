#!/usr/bin/env python3
from pathlib import Path
import re

ROOT=Path(__file__).resolve().parents[2]
runtime=[
    ROOT/"tools/mysearch/search_archive_content.py",
    ROOT/"tools/mysearch/mysearch_math_structural.py",
    ROOT/"tools/mysearch/archive_math_hopper.py",
    ROOT/"tools/mysearch/compact_receipt.py",
]
for path in runtime:
    source=path.read_text(encoding="utf-8").casefold()
    assert not re.search(r"(^|\\n)\\s*(from|import)\\s+mersearch\\b",source),path
    assert "mersearch-stable-1.0" not in source,path
    assert "mersearch/tools/" not in source,path

workflow=(ROOT/".github/workflows/mysearch-nathan-direct.yml").read_text(encoding="utf-8").casefold()
assert "path: mersearch" not in workflow
assert "ref: mersearch-stable-1.0" not in workflow
assert "mersearch/tools/" not in workflow
assert "tools/mysearch/search_archive_content.py" in workflow
assert "group: mysearch-nathan-direct" in workflow
assert "indexes/mysearch_requests/" in workflow
assert "indexes/mersearch_requests/" not in workflow
print("PASS: Mysearch runtime/workflow independence boundary")
