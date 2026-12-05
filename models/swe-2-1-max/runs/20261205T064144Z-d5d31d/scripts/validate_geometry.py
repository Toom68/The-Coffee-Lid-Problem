#!/usr/bin/env python3
import json
import sys
from pathlib import Path

import numpy as np
import trimesh

RUN_ROOT = Path(__file__).resolve().parents[1]
EXPORT_DIR = RUN_ROOT / "exports" / "candidate-v01"
OUT_DIR = RUN_ROOT / "evidence"


def mesh_metrics(path):
    mesh = trimesh.load_mesh(path, process=True)
    if isinstance(mesh, trimesh.Scene):
        meshes = list(mesh.geometry.values())
        mesh = trimesh.util.concatenate(meshes) if meshes else trimesh.Trimesh()
    result = {
        "file": path.name,
        "exists": path.exists(),
        "size_bytes": path.stat().st_size if path.exists() else 0,
    }
    if not path.exists() or mesh.vertices.size == 0:
        result.update({"status": "fail", "reason": "missing or empty mesh"})
        return result
    result.update({
        "status": "ok",
        "vertices": int(len(mesh.vertices)),
        "faces": int(len(mesh.faces)),
        "volume_mm3": float(mesh.volume) if mesh.is_volume else None,
        "watertight": bool(mesh.is_watertight),
        "winding_consistent": bool(mesh.is_winding_consistent),
        "is_volume": bool(mesh.is_volume),
        "euler_number": int(mesh.euler_number) if mesh.euler_number is not None else None,
        "components": int(len(mesh.split(only_watertight=False))),
        "bounds_mm": np.round(mesh.bounds, 4).tolist(),
        "extents_mm": np.round(mesh.extents, 4).tolist(),
    })
    return result


def main():
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    expected = [
        "lid_body.stl",
        "valve_gasket_tpu.stl",
        "rotary_dial.stl",
        "rim_seal_insert_tpu.stl",
        "rim_fit_gauge.stl",
    ]
    rows = []
    failures = []
    for name in expected:
        row = mesh_metrics(EXPORT_DIR / name)
        rows.append(row)
        if row["status"] != "ok" or not row.get("watertight") or not row.get("winding_consistent"):
            failures.append(name)

    bed_limit = np.array([180.0, 180.0, 180.0])
    for row in rows:
        if row["status"] == "ok":
            row["fits_a1_mini_build_volume"] = bool(np.all(np.array(row["extents_mm"]) <= bed_limit))
            if not row["fits_a1_mini_build_volume"]:
                failures.append(row["file"] + ":bed-fit")

    report = {
        "schema_version": 1,
        "export_dir": str(EXPORT_DIR),
        "checks": rows,
        "failure_count": len(failures),
        "failures": failures,
        "scope": "mesh topology, winding, component count, volume and bed-fit only; this does not prove printability, sealing or hot performance",
    }
    out = OUT_DIR / "geometry-validation-v01.json"
    out.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"output": str(out), "failure_count": len(failures), "failures": failures}, indent=2))
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main())
