# ratdb - detector definitions

One job: hold reusable geometry, material and optical parameter definitions.

## Inputs
- Working (this run): `ratdb/`
- Reference (every run): `src/include/`
- Reference (every run): `macros/`

Do NOT load: `build/`, `install/`, notebooks, or prior `results/`.

## Process
1. Identify whether the change is geometry, material, optical, or SiPM data.
2. Edit the smallest relevant RATDB or `.geo` file.
3. Preserve existing parameter names referenced by constructors and macros.
4. Rerun a relevant macro without rebuilding C++ for RATDB-only changes.

## Outputs
- Edited files under `ratdb/`

## Check
A RAT macro loads without unknown-table, geometry, or material errors and the
run reaches its configured output stage.
