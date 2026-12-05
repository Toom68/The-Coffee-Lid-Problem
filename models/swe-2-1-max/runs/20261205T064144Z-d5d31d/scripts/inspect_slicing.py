#!/usr/bin/env python3
import json
import re
import sys
from pathlib import Path
from zipfile import ZipFile

RUN_ROOT = Path(__file__).resolve().parents[1]
SLICING = RUN_ROOT / "slicing"
OUT = RUN_ROOT / "evidence" / "slicing-summary-v01.json"
IMGDIR = RUN_ROOT / "evidence" / "slicing-previews"


def read_text(z, name):
    try:
        return z.read(name).decode("utf-8", "ignore")
    except KeyError:
        return ""


def inspect(project):
    part = project.parent.name.replace("petg-", "")
    with ZipFile(project) as z:
        names = z.namelist()
        gcode = read_text(z, "Metadata/plate_1.gcode")
        settings = read_text(z, "Metadata/project_settings.config")
        slice_info = read_text(z, "Metadata/slice_info.config")
        preview = None
        if "Metadata/plate_1.png" in names:
            IMGDIR.mkdir(parents=True, exist_ok=True)
            preview = IMGDIR / f"{part}-plate.png"
            preview.write_bytes(z.read("Metadata/plate_1.png"))
    def first(pattern, cast=str):
        m = re.search(pattern, gcode, re.I | re.M)
        return cast(m.group(1)) if m else None
    def setting(key):
        m = re.search(rf'^\s*"{re.escape(key)}"\s*:\s*"?([^",\n]+)"?', settings, re.M)
        return m.group(1) if m else None
    warnings = []
    for line in gcode.splitlines()[:2000] + slice_info.splitlines():
        if any(w in line.lower() for w in ("warning", "error", "unsupported", "collision")):
            warnings.append(line[:300])
    return {
        "part": part,
        "project": str(project.relative_to(RUN_ROOT)),
        "project_size_bytes": project.stat().st_size,
        "preview": str(preview.relative_to(RUN_ROOT)) if preview else None,
        "model_printing_time": first(r"model printing time:\s*([^;\n]+)"),
        "total_estimated_time": first(r"total estimated time:\s*([^;\n]+)"),
        "filament_length_mm": first(r"total filament length \[mm\] :\s*([0-9.]+)", float),
        "filament_volume_cm3_reported_raw_slicer_units": first(r"total filament volume \[cm\^3\] :\s*([0-9.]+)", float),
        "filament_volume_cm3_length_derived": (first(r"total filament length \[mm\] :\s*([0-9.]+)", float) or 0) * (3.14159 * 0.875**2) / 1000.0,
        "filament_weight_g": first(r"total filament weight \[g\] :\s*([0-9.]+)", float),
        "filament_type": first(r"filament_type\s*=\s*([^\s\n]+)"),
        "nozzle_diameter": first(r"nozzle_diameter\s*=\s*([0-9.]+)") or 0.4,
        "layer_height": setting("layer_height"),
        "printer_model": setting("printer_model"),
        "support_enabled": setting("enable_support"),
        "gcode_lines": len(gcode.splitlines()),
        "warnings_detected": warnings[:20],
    }


def main():
    projects = sorted(SLICING.glob("petg-*/*.3mf"))
    rows = [inspect(p) for p in projects]
    report = {
        "schema_version": 1,
        "material_note": "All parts were sliced with Generic PETG official A1 mini profile as a geometry/toolpath screen. TPU-seal hot/material performance and exact TPU slicing remain unverified.",
        "parts": rows,
        "total_filament_weight_g": sum(r["filament_weight_g"] or 0 for r in rows),
        "scope": "successful sliced-project generation and extracted metrics only; no physical print, watertightness or hot-use validation",
    }
    OUT.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"output": str(OUT), "projects": len(rows), "total_filament_weight_g": report["total_filament_weight_g"]}, indent=2))
    return 0 if rows else 1


if __name__ == "__main__":
    sys.exit(main())
