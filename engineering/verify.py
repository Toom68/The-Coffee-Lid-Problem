"""Exercise installed tools with calibration geometry, not a coffee-lid design."""
from __future__ import annotations

import importlib.metadata
import json
import math
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
from datetime import datetime, timezone

import cadquery as cq
import matplotlib.pyplot as plt
import meshio
import numpy as np
import trimesh


ROOT = Path(__file__).resolve().parent
ARTIFACTS = ROOT / "artifacts"
ARTIFACTS.mkdir(exist_ok=True)
RUN = Path(tempfile.mkdtemp(prefix="verify-", dir=ARTIFACTS))
REPORT = {"created_utc": datetime.now(timezone.utc).isoformat(), "directory": str(RUN), "checks": {}}


def run(label: str, command: list[str], cwd: Path = RUN, timeout: int = 180) -> str:
    result = subprocess.run(command, cwd=cwd, text=True, stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT, timeout=timeout,
                            env={**os.environ, "OMP_NUM_THREADS": "2"})
    (RUN / f"{label}.log").write_text(result.stdout)
    if result.returncode:
        raise RuntimeError(f"{label}: exit {result.returncode}\n{result.stdout[-4000:]}")
    return result.stdout


def record(name: str, details: dict) -> None:
    REPORT["checks"][name] = {"passed": True, **details}
    (ARTIFACTS / "latest.json").write_text(json.dumps(REPORT, indent=2) + "\n")
    print(f"PASS {name}: {details}", flush=True)


def main() -> None:
    print(f"Verification outputs: {RUN}", flush=True)
    plate = cq.Workplane("XY").box(20, 10, 4).faces(">Z").workplane().hole(3)
    cq.exporters.export(plate, str(RUN / "calibration.step"))
    cq.exporters.export(plate, str(RUN / "calibration.stl"), tolerance=0.01, angularTolerance=0.1)
    loaded = trimesh.load_mesh(RUN / "calibration.stl")
    expected_volume = 20 * 10 * 4 - math.pi * 1.5**2 * 4
    assert plate.val().isValid() and loaded.is_watertight and loaded.is_winding_consistent
    assert math.isclose(loaded.volume, expected_volume, rel_tol=0.002)
    assert np.allclose(loaded.extents, [20, 10, 4])
    record("cad_and_mesh_integrity", {"units": "mm", "volume_mm3": float(loaded.volume),
        "dimensions_mm": loaded.extents.tolist(), "step": "calibration.step", "stl": "calibration.stl"})

    run("gmsh", ["gmsh", "-3", "calibration.step", "-format", "msh2", "-clmin", "1", "-clmax", "2",
                  "-o", "calibration.msh", "-v", "2"])
    mesh = meshio.read(RUN / "calibration.msh")
    tetra_count = sum(len(cell.data) for cell in mesh.cells if cell.type == "tetra")
    assert tetra_count > 0
    record("gmsh_volume_mesh", {"nodes": len(mesh.points), "tetrahedra": tetra_count})

    # 1 mm cube under a total 1 N axial load, E=1000 N/mm^2, nu=0.3.
    # The constant-strain solution gives ux=0.001 mm on the loaded face.
    (RUN / "tension.inp").write_text("""*HEADING
Unit cube axial tension: units N, mm, MPa
*NODE,NSET=NALL
1,0,0,0
2,1,0,0
3,1,1,0
4,0,1,0
5,0,0,1
6,1,0,1
7,1,1,1
8,0,1,1
*ELEMENT,TYPE=C3D8,ELSET=EALL
1,1,2,3,4,5,6,7,8
*MATERIAL,NAME=CALIBRATION
*ELASTIC
1000,0.3
*SOLID SECTION,ELSET=EALL,MATERIAL=CALIBRATION
*NSET,NSET=XZERO
1,4,5,8
*NSET,NSET=YZERO
1,2,5,6
*NSET,NSET=ZZERO
1,2,3,4
*BOUNDARY
XZERO,1,1
YZERO,2,2
ZZERO,3,3
*STEP
*STATIC
*CLOAD
2,1,0.25
3,1,0.25
6,1,0.25
7,1,0.25
*NODE PRINT,NSET=NALL
U
*EL PRINT,ELSET=EALL
S
*NODE FILE
U
*END STEP
""")
    run("calculix", ["ccx", "-i", "tension"])
    displacements = {}
    for line in (RUN / "tension.dat").read_text().splitlines():
        columns = line.split()
        if len(columns) == 4 and columns[0].isdigit():
            displacements[int(columns[0])] = [float(value) for value in columns[1:]]
    for node in (2, 3, 6, 7):
        assert math.isclose(displacements[node][0], 0.001, rel_tol=0.001)
    assert math.isclose(displacements[7][1], -0.0003, rel_tol=0.001)
    record("calculix_analytic_check", {"expected_displacement_mm": 0.001,
        "measured_displacement_mm": displacements[7][0]})

    run("prusaslicer", ["coffee-engineering", "prusa-slicer", "--export-gcode",
        "--load", str(ROOT / "profiles" / "a1-mini-geometry-check.ini"),
        "--output", str(RUN / "calibration.geometry-check.gcode"), str(RUN / "calibration.stl")])
    gcode = (RUN / "calibration.geometry-check.gcode").read_text()
    assert ";LAYER_CHANGE" in gcode and "filament used" in gcode
    record("prusaslicer_geometry_check", {"nozzle_mm": 0.4, "filament_mm": 1.75,
        "build_volume_mm": [180, 180, 180], "purpose": "offline geometry check; not printer-ready G-code"})

    pv_script = RUN / "render.py"
    pv_script.write_text("""from paraview.simple import *
from pathlib import Path
folder = Path(__file__).resolve().parent
reader = STLReader(FileNames=[str(folder / 'calibration.stl')])
view = GetActiveViewOrCreate('RenderView')
view.ViewSize = [800, 600]
Show(reader, view)
view.ResetCamera()
SaveScreenshot(str(folder / 'calibration.png'), view)
print('ParaView rendering complete')
""")
    run("paraview", ["coffee-engineering", "pvpython", str(pv_script)])
    assert (RUN / "calibration.png").read_bytes().startswith(b"\x89PNG\r\n\x1a\n")
    record("paraview_render", {"image": "calibration.png"})

    tutorial = Path(os.environ["FOAM_TUTORIALS"]) / "incompressibleVoF" / "damBreakLaminar"
    fluid_case = RUN / "damBreak"
    shutil.copytree(tutorial, fluid_case)
    if not (fluid_case / "0").exists() and (fluid_case / "0.orig").exists():
        shutil.copytree(fluid_case / "0.orig", fluid_case / "0")
    for entry, value in (("endTime", "0.02"), ("writeInterval", "0.01"), ("maxDeltaT", "0.002")):
        run(f"foam-set-{entry}", ["foamDictionary", "system/controlDict", "-entry", entry, "-set", value], cwd=fluid_case)
    run("foam-blockMesh", ["blockMesh"], cwd=fluid_case)
    check = run("foam-checkMesh", ["checkMesh"], cwd=fluid_case)
    assert "Mesh OK" in check
    # Current v14 tutorials initialize the liquid directly using a zonal
    # internalField. Older tutorial layouts provide a separate setFieldsDict.
    if (fluid_case / "system" / "setFieldsDict").exists():
        run("foam-setFields", ["setFields"], cwd=fluid_case)
    fluid_output = run("foam-solve", ["foamRun"], cwd=fluid_case)
    assert re.search(r"^End\s*$", fluid_output, flags=re.MULTILINE)
    assert (fluid_case / "0.02" / "alpha.water").is_file()
    record("openfoam_two_phase_solve", {"tutorial": str(tutorial), "end_time_s": 0.02,
        "scope": "installation smoke test, not validation of coffee-lid physics"})

    plt.figure(figsize=(6, 4))
    plt.bar(["Analytical", "CalculiX"], [0.001, displacements[7][0]])
    plt.ylabel("Axial displacement (mm)")
    plt.title("Installation calibration: unit cube in tension")
    plt.tight_layout()
    plt.savefig(RUN / "structural-check.png", dpi=120)
    plt.close()
    REPORT["python_version"] = sys.version
    REPORT["python_packages"] = {name: importlib.metadata.version(name) for name in
        ("cadquery", "numpy", "scipy", "matplotlib", "trimesh", "meshio")}
    REPORT["system_packages"] = run("system-versions", ["dpkg-query", "-W", "-f=${binary:Package}\t${Version}\n",
        "gmsh", "calculix-ccx", "openfoam14", "paraview", "python3-paraview", "prusa-slicer"])
    REPORT["passed"] = True
    (RUN / "report.json").write_text(json.dumps(REPORT, indent=2) + "\n")
    (ARTIFACTS / "latest.json").write_text(json.dumps(REPORT, indent=2) + "\n")
    print("All installation checks passed.", flush=True)


if __name__ == "__main__":
    try:
        main()
    except Exception as error:
        REPORT["passed"] = False
        REPORT["error"] = str(error)
        (ARTIFACTS / "latest.json").write_text(json.dumps(REPORT, indent=2) + "\n")
        raise
