# PV-Fuzzy-MPPT-PI-Control

## 1. Project overview

Reproducibility repository for a photovoltaic system
using Fuzzy MPPT and PI control in MATLAB/Simulink.

This repository contains the original simulation models,
comparative test models, Fuzzy inference system, P&O
algorithm, numerical results and supporting documentation.

The study is based on numerical simulations.
No experimental hardware validation is claimed.

## 2. Software environment

- MATLAB R2025a Update 1
- Simulink
- Fuzzy Logic Toolbox
- Simscape
- Simscape Electrical

## 3. Repository structure

| Directory | Description |
|---|---|
| models/initial | Original simulation models |
| models/comparative_tests | Models modified for comparative tests |
| models/baseline | Perturb and Observe reference model |
| models/standalone_buck | Independent Buck PI model |
| fis | Original Fuzzy inference system |
| scripts | Extracted controller source code |
| data | 86 MATLAB numerical data files |
| data/csv | 23 numerical result tables |
| docs | Comparative analysis annex and model inventories |

## 4. Simulation models

| Model | Description |
|---|---|
| PV_Boost_Fuzzy_Original.slx | Original standalone Fuzzy Boost |
| PV_Boost_Fuzzy_Comparative_Tests.slx | Boost comparative and sensitivity tests |
| PV_Boost_Buck_Battery_Original.slx | Original integrated system |
| PV_Boost_Buck_Battery_Comparative_Tests.slx | Modified integrated system |
| PV_Boost_PO_Baseline.slx | P&O comparison model |
| Buck_PI_Standalone.slx | Independent Buck PI validation model |

Original and modified models are provided separately
to support traceability of the study.

## 5. Fuzzy inference system

File: fis/fuzzy_mppt_figura7.fis

- Inputs: 2
- Outputs: 1
- Rules: 49

## 6. Comparative analysis

The following control strategies were evaluated:

- Fixed duty cycle.
- Original Fuzzy duty calculation law.
- Fuzzy incremental duty update law.
- Perturb and Observe (P&O).

The term incremental refers to the Fuzzy duty update
law, not to an independent Incremental Conductance
(INC) MPPT algorithm. INC was not implemented.

The analysis includes controller ablation, filtering,
reset logic, duty gain, voltage difference tolerance,
PI gains, battery SOC, series resistance, passive
components and numerical resolution sensitivity.

## 7. Environmental conditions

| State | Irradiance (W/m2) | Temperature (C) |
|---|---:|---:|
| E1 | 1000 | 25 |
| E2 | 700 | 25 |
| E3 | 1000 | 60 |
| E4 | 700 | 60 |

## 8. Nominal comparative test parameters

| Parameter | Value |
|---|---:|
| Initial duty cycle | 0.50 |
| Minimum duty cycle | 0.25 |
| Maximum duty cycle | 0.75 |
| Fuzzy incremental gain | 0.002 |
| P&O perturbation step | 0.002 |
| MPPT nominal update period | 0.002 s |
| Filter coefficient | 0.2 |
| Reset threshold | 0.6 A |
| Standalone Boost load | 15 ohm |
| PI proportional gain | 0.01 |
| PI integral gain | 5 |
| Battery series resistance | 0.6 ohm |
| Initial battery SOC | 85 percent |
| Boost inductance | 470 uH |
| Boost input capacitance | 100 uF |
| Boost output capacitance | 220 uF |
| Buck inductance | 730 uH |
| Buck capacitance | 52 uF |
| Nominal powergui sample time | 1 us |

These values describe nominal comparative conditions.
Individual tests vary the corresponding parameters.
They do not necessarily represent the settings of
every original or modified model as saved.

## 9. Numerical evidence

- 86 MAT files containing numerical results.
- 23 CSV files containing selected result tables.
- 12 CSV files documenting model block inventories
  and general simulation configurations.

The MAT files preserve the available original data.
CSV files provide human-readable and AI-readable
representations of selected numerical results.

The complete analysis of the 36 comparative figures
is available in:

[Comparative Analysis Annex](docs/Comparative_Analysis_Annex.pdf)

## 10. Initialization and reproduction

1. Download or clone this repository.
2. Open MATLAB R2025a with the required toolboxes.
3. Set the repository root as the current folder.
4. Execute the following command:

```matlab
run('setup_project.m')
```

5. Open the desired Simulink model.
6. Configure the parameters for the selected test
   according to the comparative analysis annex.
7. Run the simulation and compare its results with
   the corresponding MAT and CSV evidence.

The modified Boost model contains the DeltaV
protection block saved with a tolerance of 0.1 V.
Other tolerance values must be configured for the
corresponding sensitivity tests.

The presence of alternative controller blocks does
not establish which control branch is active.
The selected duty control path must be checked.

## 11. Extracted controller code

- scripts/MPPT_PO.m
- scripts/DeltaV_Protection_Block.txt

These files preserve code extracted directly from
the corresponding MATLAB Function blocks.

## 12. Scope and limitations

- This is a simulation-based engineering study.
- Universal superiority of Fuzzy MPPT is not claimed.
- P&O achieved higher mean PV power than Fuzzy
  incremental control in the four static test cases.
- The E4 MPP reference was numerically estimated.
- Some literature reference values were estimated
  from published graphs.
- Buck output voltage is not necessarily identical
  to battery terminal voltage.
- Complete integrated time-series data for the
  literature comparison are retained for E1.
  For E2, E3 and E4, stored mean values are provided.
- Numerical sensitivity analysis does not establish
  numerical convergence.
- The initialization script has been verified.
- Independent execution of every comparative test
  from a clean repository download remains pending.

## 13. Academic purpose

Electronic Engineering final degree project.
Universidad Nacional de San Agustin de Arequipa.
Arequipa, Peru.

The repository supports academic review, numerical
traceability and reproduction of simulation results.
