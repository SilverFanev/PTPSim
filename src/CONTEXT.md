# src - C++ implementation

One job: implement the `ptp` executable and PTP detector components.

## Inputs
- Working (this run): `CMakeLists.txt`
- Working (this run): `src/`
- Reference (every run): `Makefile`
- Reference (every run): `ratdb/`

Do NOT load: `build/`, `install/`, `results/`, or unrelated notebooks.

## Process
1. Make the smallest C++ or CMake change that addresses the requested behavior.
2. Keep public headers and implementation declarations in agreement.
3. Run `make` from the repository root after configuration changes.
4. For geometry or material-only changes, edit `ratdb/` instead of C++.

## Outputs
- Edited source or build configuration files in `src/` and `CMakeLists.txt`

## Check
Run `make` and report any build failure exactly; a successful build alone does
not validate detector behavior.
