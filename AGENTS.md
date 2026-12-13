# PTPSim

This repository is the DUNE FD3 PTP light-trapper simulation. It builds a
`ptp` executable, stores detector geometry and optical data, runs macros, and
produces analysis artifacts.

## Where things live

| Path | Role |
|---|---|
| [CONTEXT.md](CONTEXT.md) | repository map and routing |
| [src/CONTEXT.md](src/CONTEXT.md) | C++ implementation |
| [ratdb/CONTEXT.md](ratdb/CONTEXT.md) | detector geometry and optical parameters |
| [macros/CONTEXT.md](macros/CONTEXT.md) | simulation runs |
| [results/CONTEXT.md](results/CONTEXT.md) | run outputs and iteration records |
| [plotter/CONTEXT.md](plotter/CONTEXT.md) | plotting and post-processing |
| [README.md](README.md) | build and environment instructions |
| [_tools/](_tools/) | workspace validation tools |
| [_archive/](_archive/) | generated or superseded artifacts held for review |

## Route by task

| Task | Go to | Then |
|---|---|---|
| Build or run the simulation | [README.md](README.md) | [macros/CONTEXT.md](macros/CONTEXT.md) |
| Change C++ behavior | [src/CONTEXT.md](src/CONTEXT.md) | edit and run `make` |
| Change geometry or optics | [ratdb/CONTEXT.md](ratdb/CONTEXT.md) | rerun a macro, no C++ rebuild |
| Inspect or compare runs | [results/CONTEXT.md](results/CONTEXT.md) | plot with [plotter/CONTEXT.md](plotter/CONTEXT.md) |

The source, generated build trees, and local Git changes remain in place.
