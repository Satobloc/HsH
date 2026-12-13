#!/usr/bin/env python3
"""Lossless source-address + residual capsule codec for Credenza v0.1."""
from __future__ import annotations
import argparse, base64, hashlib, json, struct, zlib, sys
from pathlib import Path, PurePosixPath
from typing import Any

MAGIC=b"CCZ1"
SCHEMA="hsh-memory-credenza/v0.1"
TEMPLATE_ID="source-address-plus-residual/v1"
ANCHOR_FIELDS=["id","path","git_blob_sha","role","note"]
RECORD_FIELDS=["id","kind","title","status","parent","anchor_ids","purpose","completed","open_questions","next_action","return_point","external_refs"]

class CredenzaError(ValueError): pass

def canonical_json(value: Any) -> bytes:
    return json.dumps(value,ensure_ascii=False,sort_keys=True,separators=(",",":")).encode("utf-8")

def git_blob_sha(data: bytes) -> str:
    return hashlib.sha1(b"blob "+str(len(data)).encode("ascii")+b"\0"+data).hexdigest()

def validate(doc: dict[str,Any]) -> None:
    required={"schema","created_utc","repository","source_ref","template_id","meta","anchors","records"}
    if set(doc)!=required: raise CredenzaError(f"document keys must be exactly {sorted(required)}")
    if doc["schema"]!=SCHEMA or doc["template_id"]!=TEMPLATE_ID: raise CredenzaError("unsupported schema/template")
    if not isinstance(doc["anchors"],list) or not isinstance(doc["records"],list): raise CredenzaError("anchors/records must be lists")
    ids=set()
    for a in doc["anchors"]:
        if set(a)!={"id","repository","ref","path","git_blob_sha","role","note"}: raise CredenzaError("invalid anchor fields")
        if a["repository"]!=doc["repository"] or a["ref"]!=doc["source_ref"]: raise CredenzaError("v0.1 requires one shared repository/ref")
        if a["id"] in ids: raise CredenzaError("duplicate anchor id")
        ids.add(a["id"])
        p=PurePosixPath(a["path"])
        if p.is_absolute() or ".." in p.parts or len(a["git_blob_sha"])!=40: raise CredenzaError("unsafe path or invalid Git blob SHA")
    rids=set()
    for r in doc["records"]:
        if set(r)!=set(RECORD_FIELDS): raise CredenzaError("record fields differ from versioned template")
        if r["id"] in rids: raise CredenzaError("duplicate record id")
        rids.add(r["id"])
        if set(r["anchor_ids"])-ids: raise CredenzaError("record references unknown anchor")

def compact_object(doc: dict[str,Any]) -> dict[str,Any]:
    validate(doc)
    return {
      "v":1,"schema":doc["schema"],"created_utc":doc["created_utc"],
      "repository":doc["repository"],"source_ref":doc["source_ref"],
      "template_id":doc["template_id"],"meta":doc["meta"],
      "anchor_fields":ANCHOR_FIELDS,"record_fields":RECORD_FIELDS,
      "anchors":[[a[k] for k in ANCHOR_FIELDS] for a in doc["anchors"]],
      "records":[[r[k] for k in RECORD_FIELDS] for r in doc["records"]]
    }

def pack_document(doc: dict[str,Any]) -> bytes:
    raw=canonical_json(compact_object(doc))
    envelope=MAGIC+struct.pack(">Q",len(raw))+hashlib.sha256(raw).digest()+zlib.compress(raw,9)
    return base64.b64encode(envelope)+b"\n"

def unpack_document(encoded: bytes|str) -> dict[str,Any]:
    if isinstance(encoded,str): encoded=encoded.encode("ascii")
    try: envelope=base64.b64decode(b"".join(encoded.split()),validate=True)
    except Exception as exc: raise CredenzaError("invalid base64 capsule") from exc
    if len(envelope)<44 or envelope[:4]!=MAGIC: raise CredenzaError("invalid capsule header")
    n=struct.unpack(">Q",envelope[4:12])[0]; digest=envelope[12:44]
    try: raw=zlib.decompress(envelope[44:])
    except zlib.error as exc: raise CredenzaError("invalid compressed stream") from exc
    if len(raw)!=n or hashlib.sha256(raw).digest()!=digest: raise CredenzaError("capsule length/checksum mismatch")
    c=json.loads(raw.decode("utf-8"))
    if c.get("v")!=1 or c.get("anchor_fields")!=ANCHOR_FIELDS or c.get("record_fields")!=RECORD_FIELDS: raise CredenzaError("unsupported template version")
    doc={"schema":c["schema"],"created_utc":c["created_utc"],"repository":c["repository"],"source_ref":c["source_ref"],"template_id":c["template_id"],"meta":c["meta"],
         "anchors":[dict(zip(ANCHOR_FIELDS,row),repository=c["repository"],ref=c["source_ref"]) for row in c["anchors"]],
         "records":[dict(zip(RECORD_FIELDS,row)) for row in c["records"]]}
    validate(doc); return doc

def resolve_anchor(root: str|Path, anchor: dict[str,Any]) -> bytes:
    root=Path(root).resolve(); rel=PurePosixPath(anchor["path"])
    if rel.is_absolute() or ".." in rel.parts: raise CredenzaError("unsafe source path")
    path=(root/Path(*rel.parts)).resolve()
    if root not in path.parents and path!=root: raise CredenzaError("path escapes repository root")
    try: data=path.read_bytes()
    except OSError as exc: raise CredenzaError(f"source unavailable: {anchor['path']}") from exc
    actual=git_blob_sha(data)
    if actual!=anchor["git_blob_sha"]: raise CredenzaError(f"Git blob mismatch for {anchor['path']}: {actual}")
    return data

def main(argv=None) -> int:
    p=argparse.ArgumentParser(description=__doc__); s=p.add_subparsers(dest="cmd",required=True)
    a=s.add_parser("pack"); a.add_argument("input_json"); a.add_argument("output_capsule")
    b=s.add_parser("unpack"); b.add_argument("input_capsule"); b.add_argument("output_json")
    c=s.add_parser("verify"); c.add_argument("input_json"); c.add_argument("repository_root")
    d=s.add_parser("sizes"); d.add_argument("input_json")
    x=p.parse_args(argv)
    try:
        if x.cmd=="pack":
            doc=json.loads(Path(x.input_json).read_text()); Path(x.output_capsule).write_bytes(pack_document(doc)); print("packed")
        elif x.cmd=="unpack":
            doc=unpack_document(Path(x.input_capsule).read_bytes()); Path(x.output_json).write_bytes(canonical_json(doc)+b"\n"); print(f"decoded {len(doc['anchors'])} anchors / {len(doc['records'])} records")
        elif x.cmd=="verify":
            doc=json.loads(Path(x.input_json).read_text()); validate(doc)
            for a in doc["anchors"]: resolve_anchor(x.repository_root,a); print("PASS",a["id"],a["path"])
        elif x.cmd=="sizes":
            doc=json.loads(Path(x.input_json).read_text()); compact=canonical_json(compact_object(doc)); encoded=pack_document(doc)
            binary=base64.b64decode(encoded.strip())
            expanded=canonical_json(doc)
            print(json.dumps({"expanded_json_bytes":len(expanded),"factored_json_bytes":len(compact),"compressed_envelope_bytes":len(binary),"base64_capsule_bytes":len(encoded.strip())},indent=2))
        return 0
    except (CredenzaError,OSError,json.JSONDecodeError,KeyError,TypeError) as exc:
        print("ERROR:",exc,file=sys.stderr); return 2

if __name__=="__main__": raise SystemExit(main())
