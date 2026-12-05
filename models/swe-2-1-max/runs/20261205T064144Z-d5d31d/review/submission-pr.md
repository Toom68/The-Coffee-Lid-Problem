# Submission: swe-2-1-max / 20261205T064144Z-d5d31d

## Summary

Draft checkpoint for a single-model coffee-lid engineering run. The run is currently in progress and must not be interpreted as a validated lid result.

- Model: `swe-2-1-max` (`SWE-2.1 Max`), configuration-verified only; backend attestation unavailable
- Base commit: `53cc8f921def2d11f21a67dc734871364ab4f7e0`
- Run branch content: `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/`
- Contract SHA-256: `0f674079d311f9a6a0aeef5788bce85cf53aeb3d1d94e1256613f003d68c79f8`
- Reference cup SHA-256: `a692fb376bbfda6dd6302fc3daceda002bad20315f05be8913ed6140a2d99918`
- Toolchain manifest SHA-256: `26d0293bdd27d836aaad166fac8adfb51ccfdb41c9393ef68375b3b465e8f33c`

## Important deviations and limitations

- `BENCHMARK_BASE_COMMIT` was not supplied; `origin/main` was pinned as instructed.
- The pinned `origin/main` commit does not contain `benchmark/`; provisional input copies were taken read-only from `origin/setup/benchmark-protocol` at `23b892df3de046a3ba042d1912af9c1de8555b1e` and preserved under `evidence/shared-inputs/`.
- No measured McCafé cup or stock lid exists in the shared reference. Actual fit, physical performance, comparative superiority and ranking are unverified.
- No physical printing or hot-liquid testing has been performed.

## Current evidence state

This PR is a checkpoint draft while CAD, screening, analysis and review evidence are being generated. See the run README, `run.json`, `requirements.csv`, `decisions.md`, and `report.md` as the run matures.

#### Test plan

- [ ] Parameterised CAD exports reproduce successfully
- [ ] Geometry/mesh integrity checks complete
- [ ] First-order fluid/thermal/structural screening evidence committed
- [ ] A1 mini slicing inspection committed
- [ ] Independent same-model review or documented limitation committed
- [ ] Candid final report and artifact manifest committed
