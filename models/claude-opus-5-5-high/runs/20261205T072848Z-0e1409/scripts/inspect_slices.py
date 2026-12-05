"""Inspect Bambu Studio sliced 3MF projects: header stats, feature types,
support presence, per-layer extrusion and warnings. Output: RR/slicing/slice_inspection.json/.csv

Run: wsl --distribution Ubuntu-24.04 --exec coffee-engineering python \
     models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409/scripts/inspect_slices.py
"""
import csv
import glob
import hashlib
import json
import os
import re
import zipfile
from collections import Counter

RR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SL = os.path.join(RR, "slicing")
rows = []
for proj in sorted(glob.glob(os.path.join(SL, "*", "*", "*.3mf"))):
    mat, part = proj.split(os.sep)[-3], proj.split(os.sep)[-2]
    with zipfile.ZipFile(proj) as z:
        names = z.namelist()
        gname = next((n for n in names if n.endswith(".gcode")), None)
        g = z.read(gname).decode("utf-8", "replace") if gname else ""
        cfg = next((n for n in names if n.endswith("project_settings.config")), None)
        settings = json.loads(z.read(cfg)) if cfg else {}
    head = {}
    for key, pat in {"est_time": r"; (?:model printing time|total estimated time): ([^\n;]+)",
                     "filament_g": r"; total filament weight \[g\] : ([\d.]+)",
                     "filament_mm": r"; total filament length \[mm\] : ([\d.]+)",
                     "layers": r"; total layer number: (\d+)",
                     "max_z": r"; max_z_height: ([\d.]+)"}.items():
        m = re.search(pat, g)
        head[key] = m.group(1).strip() if m else None
    types = Counter(re.findall(r"^; FEATURE: (.+)$", g, re.M)) or Counter(re.findall(r"^;TYPE:(.+)$", g, re.M))
    log = os.path.join(os.path.dirname(proj), "slice.log")
    err = os.path.join(os.path.dirname(proj), "slice-errors.log")
    warn = []
    for p in (log, err):
        if os.path.exists(p):
            for line in open(p, encoding="utf-8", errors="replace"):
                if re.search(r"warn|error|overhang|floating|support", line, re.I):
                    warn.append(line.strip()[:200])
    rows.append({
        "material": mat, "part": part, "project": os.path.relpath(proj, RR),
        "project_sha256": hashlib.sha256(open(proj, "rb").read()).hexdigest(),
        "gcode_present": bool(gname), **head,
        "support_lines": sum(v for k, v in types.items() if "upport" in k),
        "bridge_features": sum(v for k, v in types.items() if "ridge" in k),
        "overhang_features": sum(v for k, v in types.items() if "verhang" in k),
        "feature_counts": dict(types),
        "enable_support": settings.get("enable_support"), "wall_loops": settings.get("wall_loops"),
        "sparse_infill_density": settings.get("sparse_infill_density"),
        "top_shell_layers": settings.get("top_shell_layers"), "bottom_shell_layers": settings.get("bottom_shell_layers"),
        "printer": settings.get("printer_settings_id"), "filament": settings.get("filament_settings_id"),
        "process": settings.get("print_settings_id"), "curr_bed_type": settings.get("curr_bed_type"),
        "nozzle_diameter": settings.get("nozzle_diameter"),
        "warnings": warn[:20],
    })
with open(os.path.join(SL, "slice_inspection.json"), "w") as f:
    json.dump(rows, f, indent=1)
with open(os.path.join(SL, "slice_inspection.csv"), "w", newline="") as f:
    keys = ["material", "part", "est_time", "filament_g", "layers", "max_z", "support_lines", "bridge_features",
            "overhang_features", "enable_support", "wall_loops", "sparse_infill_density", "printer", "filament",
            "process", "curr_bed_type", "project_sha256"]
    w = csv.DictWriter(f, fieldnames=keys, extrasaction="ignore")
    w.writeheader()
    w.writerows(rows)
for r in rows:
    print({k: r[k] for k in ("material", "part", "est_time", "filament_g", "layers", "max_z", "support_lines",
                             "bridge_features", "overhang_features", "enable_support", "sparse_infill_density",
                             "wall_loops", "printer", "filament", "curr_bed_type")})
    print("   features:", r["feature_counts"])
    print("   warnings:", r["warnings"][:5])
