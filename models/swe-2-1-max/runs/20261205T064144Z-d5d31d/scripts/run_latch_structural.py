#!/usr/bin/env python3
import json
import math
import os
import subprocess
import sys
from pathlib import Path

import cadquery as cq
import meshio

RUN_ROOT = Path(__file__).resolve().parents[1]
CASE = RUN_ROOT / "cases" / "structural-latch-v01"
EVIDENCE = RUN_ROOT / "evidence"


def run(cmd, cwd, logname):
    r = subprocess.run(cmd, cwd=cwd, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, env={**os.environ, "OMP_NUM_THREADS": "2"}, timeout=180)
    (cwd / logname).write_text(r.stdout, encoding="utf-8")
    if r.returncode:
        raise RuntimeError(f"{cmd[0]} exit {r.returncode}: {r.stdout[-2000:]}")
    return r.stdout


def write_ccx(mesh, path, e_modulus=2000.0, nu=0.38, deflection=0.55):
    pts = mesh.points
    tetra = None
    for c in mesh.cells:
        if c.type == "tetra":
            tetra = c.data
            break
    if tetra is None:
        raise RuntimeError("no tetra cells")
    xmin = min(p[0] for p in pts); xmax = max(p[0] for p in pts)
    fixed = [i + 1 for i, p in enumerate(pts) if abs(p[0] - xmin) < 1e-6]
    end = [i + 1 for i, p in enumerate(pts) if abs(p[0] - xmax) < 1e-6]
    with path.open("w", encoding="utf-8") as f:
        f.write("*HEADING\nrim latch rectangular cantilever screening: units N mm MPa\n")
        f.write("*NODE,NSET=NALL\n")
        for i, p in enumerate(pts, 1):
            f.write(f"{i},{p[0]:.9g},{p[1]:.9g},{p[2]:.9g}\n")
        f.write("*ELEMENT,TYPE=C3D4,ELSET=EALL\n")
        for i, cell in enumerate(tetra, 1):
            f.write(str(i) + "," + ",".join(str(int(x) + 1) for x in cell) + "\n")
        f.write("*MATERIAL,NAME=PETG_SCREEN\n*ELASTIC\n%.9g,%.5g\n" % (e_modulus, nu))
        f.write("*SOLID SECTION,ELSET=EALL,MATERIAL=PETG_SCREEN\n")
        for name, nodes in (("FIXED", fixed), ("END", end)):
            f.write(f"*NSET,NSET={name}\n")
            for i in range(0, len(nodes), 8):
                f.write(",".join(map(str, nodes[i:i + 8])) + "\n")
        f.write("*BOUNDARY\nFIXED,1,3\nEND,3,3,%.9g\n" % deflection)
        f.write("*STEP\n*STATIC\n*NODE PRINT,NSET=NALL\nU,RF\n*EL PRINT,ELSET=EALL\nS\n*NODE FILE\nU,RF\n*EL FILE\nS\n*END STEP\n")
    (path.parent / "fixed-nodes.txt").write_text("\n".join(map(str, fixed)) + "\n", encoding="utf-8")
    return {"nodes": len(pts), "tetrahedra": len(tetra), "fixed_nodes": len(fixed), "end_nodes": len(end)}


def parse_dat(path, fixed_nodes):
    max_sxx = 0.0; max_stress_component = 0.0; reaction_z = 0.0
    section = None
    for line in path.read_text(encoding="utf-8", errors="ignore").splitlines():
        low = line.lower()
        if low.startswith(" displacements"):
            section = "displacements"; continue
        if low.startswith(" forces"):
            section = "forces"; continue
        if low.startswith(" stresses"):
            section = "stresses"; continue
        parts = line.split()
        if section == "forces" and len(parts) == 4 and parts[0].isdigit() and int(parts[0]) in fixed_nodes:
            try: reaction_z += float(parts[3])
            except ValueError: pass
        elif section == "stresses" and len(parts) == 8 and parts[0].isdigit():
            try:
                vals = [float(x) for x in parts[2:]]
            except ValueError:
                continue
            max_sxx = max(max_sxx, abs(vals[0]))
            max_stress_component = max(max_stress_component, max(abs(x) for x in vals))
    return {"max_abs_sxx_mpa": max_sxx, "max_abs_stress_component_mpa": max_stress_component, "fixed_end_reaction_z_n": reaction_z}


def main():
    CASE.mkdir(parents=True, exist_ok=True)
    EVIDENCE.mkdir(exist_ok=True)
    length, width, thickness, deflection, e_modulus = 6.0, 8.0, 1.2, 0.55, 2000.0
    beam = cq.Workplane("XY").box(length, width, thickness).translate((length/2, 0, 0))
    cq.exporters.export(beam, str(CASE / "latch-beam.step"), unit="MM")
    run(["gmsh", "-3", "latch-beam.step", "-format", "msh2", "-clmin", "0.45", "-clmax", "0.8", "-o", "latch-beam.msh", "-v", "1"], CASE, "gmsh.log")
    mesh = meshio.read(CASE / "latch-beam.msh")
    mesh_info = write_ccx(mesh, CASE / "latch.inp", e_modulus=e_modulus, deflection=deflection)
    run(["ccx", "-i", "latch"], CASE, "ccx.log")
    fixed_ids = {int(x) for x in (CASE / "fixed-nodes.txt").read_text().split()}
    parsed = parse_dat(CASE / "latch.dat", fixed_ids)
    i = width * thickness**3 / 12.0
    force = 3 * e_modulus * i * deflection / length**3
    analytic_stress = 3 * e_modulus * (thickness/2) * deflection / length**2
    result = {
        "schema_version": 1,
        "status": "completed",
        "scope": "linear isotropic rectangular-cantilever screening of one rim latch, not a hot compliant snap-fit/contact analysis",
        "geometry": {"length_mm": length, "width_mm": width, "thickness_mm": thickness, "imposed_end_deflection_mm": deflection},
        "material": {"model": "room-temperature linear PETG screening", "elastic_modulus_mpa": e_modulus, "poisson": 0.38, "source_status": "order-of-magnitude assumption, not measured printed orientation/temperature data"},
        "mesh": mesh_info,
        "analytic_reference": {"end_force_n": force, "max_outer_fiber_stress_mpa": analytic_stress},
        "calculix": parsed,
        "interpretation": "The nominal 0.55 mm bead deflection gives order-55 MPa outer-fibre stress in this stiff 6 mm axial latch. That is high for PETG and ignores hot creep/contact, so nominal v01 rim retention geometry is a design risk requiring longer/compliant latch geometry or reduced interference.",
        "commands": ["gmsh -3 latch-beam.step -format msh2 -clmin 0.45 -clmax 0.8 -o latch-beam.msh", "ccx -i latch"],
    }
    out = EVIDENCE / "structural-latch-v01.json"
    out.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"output": str(out), "analytic_stress_mpa": analytic_stress, "mesh": mesh_info}, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
