"""End-to-end regression tests for source-preserving Mersearch signet display."""
import csv
import hashlib
import importlib.util
import json
import re
import shutil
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
    out.mkdir()
    source = root / "fixture.txt"
    original_bytes = ("needle " + signet + " tail\n").encode("utf-8")
    source.write_bytes(original_bytes)
    before = hashlib.sha256(original_bytes).hexdigest()

    # Match the compatibility hotfix used by all four production request bridges.
    runtime_text = SCRIPT.read_text(encoding="utf-8")
    hotfix_applied = False
    if not re.search(r"^TOOL_NAME\\s*=", runtime_text, flags=re.M):
        marker = "TEXT_EXTS="
        if marker not in runtime_text:
            raise AssertionError("Cannot apply the bridge compatibility hotfix")
        runtime_text = runtime_text.replace(
            marker,
            'TOOL_NAME="Mercer_Searcher_1.0"\nTOOL_VERSION="1.0"\n' + marker,
            1,
        )
        hotfix_applied = True
    runtime_script = out / "search_archive_content.py"
    runtime_script.write_text(runtime_text, encoding="utf-8")
    shutil.copy2(SCRIPT.with_name("conversation_json_sniff.py"), out / "conversation_json_sniff.py")

    subprocess.run(
        [sys.executable, str(runtime_script), str(root), "--expr", "needle",
         "--viewer-root", str(root), "--out", str(out / "results")],
        check=True,
    )

    result_dir = out / "results"
    outputs = {
        name: (result_dir / name).read_text(encoding="utf-8")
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
    assert result["tool_name"] == "Mercer_Searcher_1.0"
    jsonl_hit = json.loads(outputs["SEARCH_RESULTS.jsonl"].splitlines()[0])
    assert "[OWL]" in jsonl_hit["excerpt"]
    csv_hit = next(csv.DictReader(outputs["SEARCH_RESULTS.csv"].splitlines()))
    assert "[OWL]" in csv_hit["excerpt"]
    assert "Provenance notice" in outputs["SEARCH_RESULTS.md"]

    after = hashlib.sha256(source.read_bytes()).hexdigest()
    assert before == after
    assert source.read_bytes() == original_bytes

print("PASS: bridge-compatible CLI, JSON/JSONL/CSV/Markdown redaction, and source-byte/hash preservation")
