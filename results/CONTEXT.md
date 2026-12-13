# results - simulation products

One job: separate run evidence and iteration artifacts from reusable sources.

## Inputs
- Working (this run): `results/`
- Working (this run): `macros/reference_delta/`
- Reference (every run): `ratdb/`

Do NOT load: `build/`, `install/`, C++ source, or unrelated notebook checkpoints.

## Process
1. Identify the run configuration and timestamp represented by the artifact.
2. Keep ROOT, log, and plot artifacts together with their source macro where practical.
3. Prefer a dated iteration folder over ambiguous root-level outputs.
4. Use notebooks or scripts in `plotter/` for derived plots.

## Outputs
- Run directories, ROOT files, logs, or derived plots under `results/`

## Check
Each reported artifact must exist and its source macro or run command must be
traceable. A missing source or ambiguous artifact is marked unverified, not pass.
