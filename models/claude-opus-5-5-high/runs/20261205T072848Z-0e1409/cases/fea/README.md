# W3 CalculiX finger decks (CL-1, params v1 / v1.2 finger geometry)

Compact example decks are kept here; all decks (including the ~1 MB level-3
meshes) are regenerated deterministically by

    wsl --distribution Ubuntu-24.04 --exec coffee-engineering python models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409/scripts/fea_build.py

into `RR/scratch/fea/decks/` (git-ignored), run one at a time with 2 threads by
`RR/scripts/fea_run.sh [job ...]` (each in `RR/scratch/fea/<job>/`, `ccx -i <job>`)
and post-processed by `RR/scripts/fea_extract.py`.

Job name: `<variant>-<bc>_<material><T>_m<level>[_P<load>]`
- variant `curved` = true cylindrical-segment finger, `flat` = flat plate comparator
- bc `line` = rigid vertical lobe touching the finger on the band bottom edge
  (z = RING_BOTTOM_Z), `band` = whole band face forced to the lobe radius (bound)
- level 1/2/3 = target element edge 0.8 / 0.5 / 0.32 mm, C3D20R
- steps: 1 peak lift CAM_LIFT, 2 detent rest CAM_LIFT-CAM_DETENT_DEPTH,
  3 pull-off pressure on the hook-top strip ramped to P_ref (60 N or 200 N per finger)

Files here: `curved-line_PETG22_m1.inp`, `curved-line_PETG22_m2.inp`,
`curved-band_PETG22_m2.inp` (copies of the generated decks that were run).
