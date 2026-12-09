import sys, tempfile, unittest
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT))
from tools.credenza_codec import SCHEMA,TEMPLATE_ID,CredenzaError,git_blob_sha,pack_document,unpack_document,resolve_anchor

class CodecTests(unittest.TestCase):
    def sample(self,root):
        data=b"Exact source bytes\r\nsecond line\n"; (root/"sample.txt").write_bytes(data)
        doc={"schema":SCHEMA,"created_utc":"2026-12-09T05:53:00Z","repository":"Satobloc/HsH","source_ref":"test-ref","template_id":TEMPLATE_ID,"meta":{"purpose":"test","loss_model":"lossless"},
        "anchors":[{"id":"SRC:0001","repository":"Satobloc/HsH","ref":"test-ref","path":"sample.txt","git_blob_sha":git_blob_sha(data),"role":"fixture","note":"byte exact"}],
        "records":[{"id":"META:0001","kind":"test","title":"roundtrip","status":"active","parent":"root","anchor_ids":["SRC:0001"],"purpose":"test exact roundtrip","completed":["fixture created"],"open_questions":[],"next_action":"verify","return_point":"test","external_refs":[]}]}
        return doc,data
    def test_structural_roundtrip(self):
        with tempfile.TemporaryDirectory() as td:
            doc,_=self.sample(Path(td)); self.assertEqual(unpack_document(pack_document(doc)),doc)
    def test_exact_source_bytes(self):
        with tempfile.TemporaryDirectory() as td:
            doc,data=self.sample(Path(td)); self.assertEqual(resolve_anchor(td,doc["anchors"][0]),data)
    def test_changed_source_rejected(self):
        with tempfile.TemporaryDirectory() as td:
            doc,_=self.sample(Path(td)); (Path(td)/"sample.txt").write_bytes(b"changed")
            with self.assertRaises(CredenzaError): resolve_anchor(td,doc["anchors"][0])
    def test_missing_source_rejected(self):
        with tempfile.TemporaryDirectory() as td:
            doc,_=self.sample(Path(td)); (Path(td)/"sample.txt").unlink()
            with self.assertRaises(CredenzaError): resolve_anchor(td,doc["anchors"][0])
    def test_path_escape_rejected(self):
        with tempfile.TemporaryDirectory() as td:
            doc,_=self.sample(Path(td)); doc["anchors"][0]["path"]="../outside.txt"
            with self.assertRaises(CredenzaError): resolve_anchor(td,doc["anchors"][0])
    def test_corrupt_capsule_rejected(self):
        with tempfile.TemporaryDirectory() as td:
            doc,_=self.sample(Path(td)); b=bytearray(pack_document(doc)); b[-5]=ord("A") if b[-5]!=ord("A") else ord("B")
            with self.assertRaises(CredenzaError): unpack_document(bytes(b))

if __name__=="__main__": unittest.main()
