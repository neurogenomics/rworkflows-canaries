# `rworkflows-canaries`

Nightly canary fixture packages and empirical `https://bioconductor.org/config.yaml` observations for [`neurogenomics/rworkflows`](https://github.com/neurogenomics/rworkflows).

## Hard Invariant

**Observations are empirical receipts, never a live runtime dependency of CI.**
Production `rworkflows` runs must never hard-fail if a registry URL is unreachable; `rworkflows` consumes bundled/pinned overlay snapshots derived from `bioconductor.org/config.yaml` + canary runs.

## 5-Package Fixture Roadmap

### Week 1 (Active)
- **`packages/canaryCRAN`**: Minimal pure-R CRAN package (`testthat` v3, vignette, `R CMD check --as-cran`). Tests both `dep_solver: remotes` and opt-in `dep_solver: pak`, plus backward compatibility of deprecated `run_telemetry: true`.
- **`packages/canaryBiocS4`**: Minimal Bioconductor S4 package (`methods`, `BiocGenerics`, `S4Vectors`, `BiocStyle`, `BiocCheck`, container `safe.directory`). Runs **Bioc `release` on Linux/macOS/Windows** and **Bioc `devel` on Linux only** (avoiding early-cycle alert fatigue from missing macOS/Windows devel binaries).

### Weeks 2–3 (Planned)
- `packages/canaryCompiled` — Minimal `Rcpp` + Fortran + compiled system library (`zlib`/`curl`).
- `packages/canaryReticulate` — `reticulate` + minimal `Miniforge3` env (`EACCES` `#128` guard).
- `packages/canaryHeavySuggests` — Declares a heavy Bioconductor annotation pkg in `Suggests` and asserts it is **not** installed when excluded (`#108`), plus `pkgdown` + dry-run `Dockerfile`.

## Observation Schema
Each nightly run (`03:30 UTC`) and manual `workflow_dispatch` uploads an `observations/YYYY-MM-DD.json` artifact recording:
- `schema_version`, `observed_at`, `rworkflows_ref`, `bioc_config_sha256`
- Per-fixture `os`, `bioc_channel`, `bioc_version`, `r_version`, `dep_solver`, `status`, `duration_sec`, `failure_stage`, `override_note`
