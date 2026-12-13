# macros - simulation run configuration

One job: configure repeatable PTPSim executions and hold their input macros.

## Inputs
- Working (this run): `macros/`
- Reference (every run): `ratdb/`
- Reference (every run): `install/bin/ptp.sh`
- Reference (every run): `README.md`

Do NOT load: `build/`, `install/share/` internals, notebooks, or prior root logs.

## Process
1. Choose or copy the smallest macro for the requested geometry and run mode.
2. Keep geometry, source, particle, and output settings explicit in the macro.
3. Source the installed environment and runtime script before executing `ptp`.
4. Preserve run-specific copies separately from reusable macros.

## Outputs
- An edited or newly named `.mac` file under `macros/`
- A run log and/or ROOT output reported in `results/`

## Check
The selected `ptp` command starts, reads the macro, and completes or stops with
a concrete RAT/Geant4 error. Inspect the output file only after process exit.
