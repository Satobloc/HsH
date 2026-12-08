"""End-to-end regression tests for source-preserving Mersearch signet display."""
import csv
import hashlib
import importlib.util
import json
import subprocess
import sys
from pathlib import Path
from tempfile import TemporaryDirectory

SCRIPT = Path(__file__).with_name("search_archive_content.py")
spec = importlib.util.spec_from_file_location("mersearch_searcher", SCRIPT)
module = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = module
spec.loader.exec_module(module)

signet = chr(0x1F989)
assert module.display_text("before " + signet + " after") == "before [OWL] after"
assert signet not in module.display_text("before " + signet + " after")
nested = {"excerpt": ["x" + signet], "metadata": {"query": signet}}
shown = module.display_value(nested)
assert shown == {"excerpt": ["x[OWL]"], "metadata": {"query": "[OWL]"}}
assert signet not in repr(shown)

with TemporaryDirectory() as tmp:
    root = Path(tmp) / "source"
    out = Path(tmp) / "out"
    root.mkdir()
    source = root / "fixture.json"
    original_obj = {
        "id": "fixture-conversation",
        "conversation_id": "fixture-conversation",
        "title": "Synthetic signet display fixture",
        "mapping": {
            "message-1": {
                "message": {
                    "id": "message-1",
                    "create_time": 1796730000,
                    "author": {"role": "user", "name": "Nathan"},
                    "content": {"parts": ["needle " + signet + " tail"]},
                }
            }
        },
    }
    source.write_text(json.dumps(original_obj, ensure_ascii=False), encoding="utf-8")
    original_bytes = source.read_bytes()
    before = hashlib.sha256(original_bytes).hexdigest()

    subprocess.run(
        [sys.executable, str(SCRIPT), str(root), "--expr", "needle", "--out", str(out)],
        check=True, capture_output=True, text=True,
    )

    outputs = {
        name: (out / name).read_text(encoding="utf-8")
        for name in ("SEARCH_RESULTS.json", "SEARCH_RESULTS.jsonl",
                     "SEARCH_RESULTS.csv", "SEARCH_RESULTS.md")
    }
    for name, content in outputs.items():
        assert signet not in content, f"literal signet leaked into {name}"
        assert "[OWL]" in content, f"display substitution missing from {name}"

    result = json.loads(outputs["SEARCH_RESULTS.json"])
    hit = result["hits"][0]
    assert "[OWL]" in hit["excerpt"]
    assert hit["source_sha256"] == before
    jsonl_hit = json.loads(outputs["SEARCH_RESULTS.jsonl"].splitlines()[0])
    assert "[OWL]" in jsonl_hit["excerpt"]
    csv_hit = next(csv.DictReader(outputs["SEARCH_RESULTS.csv"].splitlines()))
    assert "[OWL]" in csv_hit["excerpt"]
    assert "Provenance notice" in outputs["SEARCH_RESULTS.md"]

    after = hashlib.sha256(source.read_bytes()).hexdigest()
    assert before == after
    assert source.read_bytes() == original_bytes

print("PASS: helper, JSON/JSONL/CSV/Markdown output redaction, and source-byte/hash preservation")
