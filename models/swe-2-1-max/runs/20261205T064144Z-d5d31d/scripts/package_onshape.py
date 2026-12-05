#!/usr/bin/env python3
import hashlib
import json
import sys
import zipfile
from pathlib import Path

import cadquery as cq

RUN_ROOT = Path(__file__).resolve().parents[1]
CAD = RUN_ROOT / "exports" / "candidate-v01"
OUTDIR = RUN_ROOT / "exports" / "onshape"
ZIP = OUTDIR / "coffee-lid-candidate-v01-onshape.zip"
REPORT = RUN_ROOT / "evidence" / "onshape-package-v01.json"

FILES = [
    "assembly_closed.step",
    "assembly_open.step",
    "assembly_exploded.step",
    "lid_body.step",
    "rotary_dial.step",
    "valve_gasket_tpu.step",
    "rim_seal_insert_tpu.step",
    "rim_fit_gauge.step",
    "reference_cup_placeholder_not_measured.step",
    "geometry-manifest.json",
    "geometry-metrics.csv",
]


def sha256(path):
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def inspect_step(path):
    try:
        shape = cq.importers.importStep(str(path))
        solids = shape.solids().size()
        compounds = shape.compounds().size()
        valid = all(s.isValid() for s in shape.solids()) if solids else False
        return {"status": "readable", "solids": solids, "compounds": compounds, "all_solids_valid": valid}
    except Exception as exc:
        return {"status": "error", "error": str(exc)}


def main():
    OUTDIR.mkdir(parents=True, exist_ok=True)
    readme = OUTDIR / "README-ONSHAPE.md"
    readme.write_text(
        "# Onshape import package — candidate v01\n\n"
        "This package contains ISO 10303-21 AP214 STEP files exported in millimetres.\n\n"
        "Recommended import order:\n\n"
        "1. Import `assembly_closed.step` to inspect the assembled concept.\n"
        "2. Import `assembly_open.step` or `assembly_exploded.step` to inspect the valve states/part spacing.\n"
        "3. Import individual part STEP files if you need editable separated solids or cleaner part Studios.\n\n"
        "Onshape import notes:\n\n"
        "- In Onshape, choose **Import**, select this zip or an individual `.step` file, and keep units as millimetres.\n"
        "- `reference_cup_placeholder_not_measured.step` is not a measured McCafé cup; it is only a provisional visual/fit placeholder.\n"
        "- This CAD is a prototype concept. It is not validated for hot coffee, food contact, spill resistance, or actual McCafé rim fit.\n"
        "- Source parameters are in `design/parameters.json`; the generator is `scripts/build_cad.py`.\n",
        encoding="utf-8",
    )
    entries = []
    failures = []
    with zipfile.ZipFile(ZIP, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as z:
        z.write(readme, "README-ONSHAPE.md")
        for name in FILES:
            p = CAD / name
            info = {"path": name, "bytes": p.stat().st_size, "sha256": sha256(p)}
            if name.endswith(".step"):
                info["step_readback"] = inspect_step(p)
                if info["step_readback"]["status"] != "readable":
                    failures.append(name)
            entries.append(info)
            z.write(p, name)
        z.write(RUN_ROOT / "design" / "parameters.json", "parameters.json")
    report = {
        "schema_version": 1,
        "status": "pass" if not failures else "fail",
        "package": str(ZIP.relative_to(RUN_ROOT)),
        "package_sha256": sha256(ZIP),
        "package_bytes": ZIP.stat().st_size,
        "format": "STEP AP214, mm units, zip package",
        "scope": "CadQuery/OpenCascade STEP readback validation only; not an Onshape cloud import attestation",
        "entries": entries,
        "failures": failures,
    }
    REPORT.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"status": report["status"], "package": str(ZIP), "sha256": report["package_sha256"], "bytes": report["package_bytes"]}, indent=2))
    return 0 if not failures else 1


if __name__ == "__main__":
    sys.exit(main())
