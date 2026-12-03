"""Regression tests for Mersearch's source-preserving signet display rule."""
import hashlib
import importlib.util
import sys
from pathlib import Path
from tempfile import TemporaryDirectory

script = Path(__file__).with_name("search_archive_content.py")
spec = importlib.util.spec_from_file_location("mersearch_searcher", script)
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
    source = Path(tmp) / "original.txt"
    original = ("Nathan's original " + signet + " source").encode("utf-8")
    source.write_bytes(original)
    before = hashlib.sha256(source.read_bytes()).hexdigest()
    # Display transformation is applied to a derived string, never the file.
    derived = module.display_text(source.read_text(encoding="utf-8"))
    after = hashlib.sha256(source.read_bytes()).hexdigest()
    assert "[OWL]" in derived and signet not in derived
    assert before == after
    assert source.read_bytes() == original

print("PASS signet substitution, nested output sanitization, and source-byte preservation")
