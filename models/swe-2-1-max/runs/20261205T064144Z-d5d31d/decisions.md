# Decision log

## D0 — input baseline and missing shared files

Decision: pin `origin/main` at `53cc8f921def2d11f21a67dc734871364ab4f7e0` because `BENCHMARK_BASE_COMMIT` was absent. Because that commit lacks `benchmark/`, use exact read-only copies of the organiser setup-branch shared inputs at `23b892df3de046a3ba042d1912af9c1de8555b1e` as provisional inputs, copied into `evidence/shared-inputs/` for audit. Do not edit shared files.

Consequence: exploratory/unranked run. Actual McCafé fit cannot be claimed.

## D1 — delegation route

Decision: prefer native background `subagent_general` workers. Official Devin documentation states that this profile uses the same model as the parent, while `subagent_explore` is router-selected. Do not use `subagent_explore`, custom unpinned profiles, mixed-model routing or Orca worker model flags without a verified exact-model route.

Status: active; backend attestation remains unavailable.

## D2 — architecture exploration requirement

At least three materially different architectures will be screened before selecting a candidate. Planned architecture families: rotating/spool valve, sliding/duckbill hybrid, and deformable membrane/strawless spout. Selection will be requirement- and manufacturing-risk-based, not novelty-based.
