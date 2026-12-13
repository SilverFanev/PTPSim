# PTPSim - the repository map

PTPSim separates editable source and configuration from generated products.

| Shelf | Job |
|---|---|
| `src/` | C++ executable and detector construction implementation |
| `ratdb/` | geometry, materials, optics and detector parameter records |
| `macros/` | Geant4/RAT macros that configure simulation runs |
| `plotter/`, `utilities/` | post-processing and plotting tools |
| `results/`, root `*.root` and `*.log` | product artifacts from local runs |
| `build/`, `install/` | generated build/install trees; rebuild or delete safely |
| `_archive/` | checkpoint and superseded generated artifacts |

Read only the contract for the area being changed, plus its listed inputs.
Status comes from existing files and Git state; do not infer a run from README
text alone. Every run-specific output should remain separate from reusable
source and parameter files.

Validation: `python -I _tools/links.py` from the repository root.
