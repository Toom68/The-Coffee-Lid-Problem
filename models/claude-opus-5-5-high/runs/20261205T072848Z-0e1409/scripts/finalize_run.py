"""Finalize run.json and write artifacts.json (relative path, size, SHA-256, purpose).
Usage: python finalize_run.py <finished_utc> <design_snapshot_commit>
"""
import hashlib
import json
import os
import sys

RR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
finished, design_commit = sys.argv[1], sys.argv[2]

PURPOSE = [("design/", "authoritative parametric CAD source"), ("exports/", "neutral CAD exports / print STL / assembly guide"),
           ("slicing/", "Bambu Studio A1 mini sliced projects, resolved profiles, logs, inspection"),
           ("evidence/cad/", "CAD checks, section and exploded views"), ("evidence/analytic/", "first-order analytical screening"),
           ("evidence/slicing/", "toolpath inspection plots (incl. superseded iterations)"),
           ("evidence/fea/", "CalculiX finger study evidence (W3/W3b)"), ("evidence/cfd/", "OpenFOAM 2D screening evidence (W2 + parent)"),
           ("cases/fea/", "CalculiX input decks"), ("cases/cfd/", "OpenFOAM case dictionaries"),
           ("scripts/", "build / solve / extract / reproduce scripts"), ("review/", "worker briefs, worker reports, review")]
arts = []
for root, dirs, files in os.walk(RR):
    rel_root = os.path.relpath(root, RR).replace(os.sep, "/")
    if rel_root.startswith("scratch"):
        continue
    for f in sorted(files):
        rel = (f if rel_root == "." else f"{rel_root}/{f}")
        if rel == "artifacts.json":
            continue
        p = os.path.join(root, f)
        purpose = next((v for k, v in PURPOSE if rel.startswith(k)), "run record / documentation")
        arts.append({"path": rel, "bytes": os.path.getsize(p),
                     "sha256": hashlib.sha256(open(p, "rb").read()).hexdigest(), "purpose": purpose})
arts.sort(key=lambda a: a["path"])
total = sum(a["bytes"] for a in arts)
omitted = {"scratch/": "git-ignored: OpenFOAM time directories, CalculiX .frd/meshes, superseded v1 slices (scratch/slicing_v1), "
                       "logs. Regenerate with scripts/reproduce.sh full (CFD/FEA) and scripts/slice_all.ps1."}
json.dump({"run_id": "20261205T072848Z-0e1409", "n_files": len(arts), "total_bytes": total,
           "largest_file_bytes": max(a["bytes"] for a in arts), "omitted": omitted, "artifacts": arts},
          open(os.path.join(RR, "artifacts.json"), "w"), indent=1)

run = json.load(open(os.path.join(RR, "run.json")))
run["finished_utc"] = finished
run["design_snapshot_commit"] = design_commit
run["design_revision"] = "v2.0 (design/params.py sha256 88d32ca65369152451acf9df75121bb85469205c73fd174ef6e421eac50e8217)"
run["resource_usage"].update({
    "elapsed_seconds": int((__import__("datetime").datetime.fromisoformat(finished.replace("Z", "+00:00")) - __import__("datetime").datetime.fromisoformat(run["started_utc"].replace("Z", "+00:00"))).total_seconds()),
    "solver_cpu_seconds": "unknown (wall-clock recorded instead)",
    "local_solver_cpu_seconds": "unknown; solver wall-clock: OpenFOAM W2 585+499+1569+477+692 s, parent 484 s (2 MPI ranks each); CalculiX W3/W3b ~13 + ~20 jobs, finest-mesh jobs ~4-9 min each (evidence/fea/run_log.csv)",
    "cloud_solver_cpu_seconds": 0,
    "peak_solver_memory_gib": "1.03 GB single CalculiX job (W3b finest mesh) + ~0.33 GB OpenFOAM concurrently (~1.4 GB combined, below the 3 GiB local cap)",
    "peak_active_delegated_workers": 3,
    "peak_concurrent_solver_jobs": 2,
    "tokens_parent_and_children": "unknown (not exposed by the CLI)",
    "provider_cost_if_reported": "unknown",
    "measurement_method": "wall-clock from worker reports/logs; /usr/bin/time max RSS for OpenFOAM; worker-reported RSS for CalculiX; host memory via free -m and Win32_OperatingSystem",
})
run["execution"]["worker_plan"] = "3 parallel local background subagent_general workers at start (W1 research, W2 CFD, W3 FEA), then W3 resumed (W3b) for v2.0 and one read-only reviewer R1; parent did CAD, slicing, analytic, integration"
run["execution"]["parallelism_exceptions"] = [
    "No Devin Cloud workers: toolchain would need provisioning in-session within the 180 min budget and the cloud route's honouring of the model selector was not verified; Windows host had ~2-3 GiB free RAM.",
    "Council not run: the two-seat council plus staff would exceed the 3-active-worker allowance while W2/W3 ran and the host had ~2 GiB free physical memory; replaced by one bounded same-model reviewer (R1) covering both seat duties. Labelled as a single-seat same-model review, not a council."]
run["delegation"] = [
    {"id": "W1", "agent_id": "4d25d084", "role": "requirements/prior art/materials/test plan", "route": "Devin background subagent_general (documented parent-model inheritance)", "location": "local", "start_utc": "2026-12-05T07:34:50Z", "end_utc": "2026-12-05T07:45Z", "outputs": ["research.md", "requirements.csv", "physical-test-plan.md", "review/W1-report.md"], "identity": "configuration_verified (inheritance); backend not attested"},
    {"id": "W2", "agent_id": "a2065719", "role": "OpenFOAM 2D spout/vent screening", "route": "same", "location": "local (WSL)", "start_utc": "2026-12-05T07:34:55Z", "end_utc": "2026-12-05T08:50Z", "outputs": ["cases/cfd/", "evidence/cfd/", "scripts/cfd_*", "review/W2-report.md"], "identity": "configuration_verified; backend not attested", "caveat": "cases used params v1, v1.2, v1.3, v2.0 as the parent revised the design (decisions.md D-06/D-09)"},
    {"id": "W3", "agent_id": "9f099133", "role": "CalculiX finger retention (v1.3)", "route": "same", "location": "local (WSL)", "start_utc": "2026-12-05T07:35Z", "end_utc": "2026-12-05T08:10Z", "outputs": ["cases/fea/", "evidence/fea/", "scripts/fea_*", "review/W3-report.md"], "identity": "configuration_verified; backend not attested"},
    {"id": "W3b", "agent_id": "9f099133 (resumed)", "role": "CalculiX re-run on v2.0", "route": "same (resume)", "location": "local (WSL)", "start_utc": "2026-12-05T08:12Z", "end_utc": "2026-12-05T08:47:35Z", "outputs": ["evidence/fea/*v2.0*", "review/W3-report.md (addendum)"], "identity": "configuration_verified; backend not attested"},
    {"id": "R1", "agent_id": "f24481d3", "role": "independent same-model failure review (both council duties, one seat)", "route": "same", "location": "local", "start_utc": "2026-12-05T08:48Z", "end_utc": "2026-12-05T08:59Z", "outputs": ["review/R1-review.md"], "identity": "configuration_verified; backend not attested"}]
run["council"] = {"used": False, "identity_check": None, "snapshot_commit": None, "result_paths": ["review/R1-review.md"],
                  "reason_if_skipped": run["execution"]["parallelism_exceptions"][1]}
run["validation"] = {"cad": "pass (valid single solids, watertight STL, zero unintended interference)",
                     "mesh": "inconclusive (CFD checkMesh OK; FEA meshes converged for global metrics; hook-corner peak not converged)",
                     "structural": "inconclusive (v1.3 fail; v2.0 root strain below screening limit but R-ATT-07 engagement fail at assumed 89 mm rim)",
                     "fluid": "inconclusive (2D, mixed revisions, short holds)",
                     "thermal": "inconclusive (analytic 1-D only); PLA/PETG at 90 C fail vs proposed threshold",
                     "slicing": "pass (all parts sliced support-free with official A1 mini profiles; not printed)",
                     "physical_fit": "not_run", "physical_spill": "not_run", "hot_material_performance": "not_run",
                     "food_contact_suitability": "not_run"}
run["final_status"] = "provisional-concept-partial-simulated-feasibility"
run["ranking_eligible"] = False
run["deviations"] = [
    "Base commit 23b892d (setup/benchmark-protocol) instead of origin/main, which lacks benchmark/ (decisions.md D-01).",
    "params.py revised v0->v1->v1.1->v1.2->v1.3->v2.0 while W2/W3 were running; W2 CFD cases used mixed revisions (W2-report table).",
    "CFD 2D planar only; holds shortened; many contract cases not run.",
    "No council; single same-model reviewer instead.",
    "Cup fixture assumed (reference-cup.json all null). The bundled measurement request (benchmark/MEASUREMENTS.md set) was not issued early in the run; it is issued in the final hand-off message instead."]
run["blocking_unknowns"] = ["measured McCafe medium hot cup rim/neck/inner-diameter profile and sample variation",
                            "stock lid geometry and baseline results", "absolute pass thresholds",
                            "hot creep/set of printed fingers", "paper bead stiffness wet/hot"]
run["artifact_manifest"] = "artifacts.json"
json.dump(run, open(os.path.join(RR, "run.json"), "w"), indent=2)
print("artifacts:", len(arts), "files,", total, "bytes; largest", max(a["bytes"] for a in arts))
