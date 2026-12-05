# SWE-2.1 Max coffee-lid run 20261205T064144Z-d5d31d

**Status:** in progress; provisional concept only. No measured McCafé medium hot cup or stock lid was supplied, so actual fit, superiority and benchmark ranking are unverified.

## Quick orientation

- Authoritative run metadata: [`run.json`](run.json)
- Requirements matrix: [`requirements.csv`](requirements.csv)
- Design decisions and alternatives: [`decisions.md`](decisions.md)
- Research log: [`research.md`](research.md)
- Technical report: [`report.md`](report.md) (created during integration)
- Physical test plan: [`physical-test-plan.md`](physical-test-plan.md)
- Raw result rows: [`results.csv`](results.csv)
- Exact copies of provisional shared inputs used by this run: [`evidence/shared-inputs/`](evidence/shared-inputs/)

## Critical input caveat

`BENCHMARK_BASE_COMMIT` was not set. `origin/main` was pinned at `53cc8f921def2d11f21a67dc734871364ab4f7e0`, but that commit does not contain `benchmark/`. The missing shared files were copied without modification from the organiser setup branch `origin/setup/benchmark-protocol` at `23b892df3de046a3ba042d1912af9c1de8555b1e` for traceability. This is a disclosed deviation, not a silent input update.

Input SHA-256 values used initially:

- contract: `0f674079d311f9a6a0aeef5788bce85cf53aeb3d1d94e1256613f003d68c79f8`
- reference cup: `a692fb376bbfda6dd6302fc3daceda002bad20315f05be8913ed6140a2d99918`
- toolchain manifest: `26d0293bdd27d836aaad166fac8adfb51ccfdb41c9393ef68375b3b465e8f33c`

## Reproduction placeholder

The intended reproduction command will be documented here after CAD and screening scripts are frozen. It will use only committed inputs and the shared `Ubuntu-24.04` launcher.
