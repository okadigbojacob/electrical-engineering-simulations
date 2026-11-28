# Radial Distribution Load Flow — MATLAB

A balanced five-bus, 11 kV distribution feeder model using the backward/forward sweep method. The study evaluates voltage profiles, branch currents, active losses and the influence of load growth.

## Run
In MATLAB, change the current folder to this directory and execute:
```matlab
run_study
test_loadflow
```
Base MATLAB is sufficient; no additional toolbox is required.

## Method
Use a 1 MVA three-phase base and an 11 kV line-to-line voltage base. The impedance base is 121 ohms. For each iteration, calculate load current as conj(S/V) in per unit, sum downstream currents in a backward sweep, then update bus voltages using V_child = V_parent - Z I in a forward sweep. Stop when the maximum complex voltage change is below 1e-10 p.u. Branch complex losses are |I|² Z; the source power must equal load power plus branch losses.

## Network
Branches: 1–2, 2–3, 3–4, 2–5. Bus 1 is the slack bus. Total nominal demand is 800 kW and 375 kvar. Branch impedances and load values are defined in radial_loadflow.m.

## Verification
test_loadflow.m checks no-load conditions, voltage bounds, positive losses, complex power balance, load sensitivity and invalid input rejection. The equivalent combined load-sweep script was executed in MATLAB Online: eight numerical checks passed, including convergence, voltage bounds, losses and power balance. The separate function-level invalid-input test has not been executed in MATLAB.

## Scope
Illustrative balanced steady-state network with constant PQ loads and no shunt capacitance, voltage regulators or distributed generation. This is a computational study, not a validated model of an operating installation.
