import json
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CREDENZA = ROOT / "WORKSPACES" / "COMMON" / "CREDENZA"
sys.path.insert(0, str(ROOT))
from tools.credenza_codec import unpack_document, pack_document


class CredenzaColdStartTests(unittest.TestCase):
    def test_orientation_sections_and_runner_targets(self):
        readme = (CREDENZA / "README.md").read_text(encoding="utf-8").lower()
        for phrase in ("start here", "overview", "active work", "parking lot", "runner bar", "tock-tick heartbeat", "losslessness and failure behavior", "training institute"):
            self.assertIn(phrase, readme)
        runner = json.loads((CREDENZA / "runner.json").read_text(encoding="utf-8"))
        registry = CREDENZA / runner["registry"]
        self.assertTrue(registry.is_file())
        for alias, entry in runner["aliases"].items():
            target = entry["path"].split("#", 1)[0]
            path = (CREDENZA / target).resolve()
            self.assertTrue(path.is_file(), f"alias {alias}: {path}")
            self.assertTrue(path.is_relative_to(ROOT.resolve()), f"alias {alias} escapes repo")

    def test_manifest_record_and_live_tock_are_distinct_and_recoverable(self):
        runner = json.loads((CREDENZA / "runner.json").read_text(encoding="utf-8"))
        manifest = json.loads((CREDENZA / "pilot-manifest.json").read_text(encoding="utf-8"))
        ids = {row["id"] for row in manifest["records"]}
        self.assertIn(runner["current_active_id"], ids)
        tocks = {row["id"]: row for row in runner["tocks"]}
        active_id = runner["current_active_tock_id"]
        self.assertIn(active_id, tocks)
        self.assertEqual(active_id, "FLOW:TRAINING:INSTITUTE:001")
        for item in tocks.values():
            self.assertEqual(item["ticker"].count("@"), 1)
            self.assertEqual(len([ch for ch in item["ticker"] if ch != "@"]), len(item["tick_ids"]))
        parked = next(row for row in manifest["records"] if row["id"] == "FLOW:PARKED:0001")
        self.assertIn("MERIDIAN_H1359_S4", parked["return_point"])
        self.assertIn("PR2375", parked["return_point"])

    def test_capsule_decodes_to_exact_committed_manifest(self):
        manifest = json.loads((CREDENZA / "pilot-manifest.json").read_text(encoding="utf-8"))
        capsule = (CREDENZA / "pilot-capsule.b64").read_bytes()
        self.assertEqual(unpack_document(capsule), manifest)
        self.assertEqual(pack_document(manifest), capsule)


if __name__ == "__main__":
    unittest.main()
