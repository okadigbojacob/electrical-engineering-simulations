# Electrical Engineering Simulations

Computational models for transformer performance, three-phase short-circuit analysis and distribution feeder voltage drop and power losses, implemented in Python, C++ and MATLAB using defined illustrative inputs.

[Engineering portfolio (PDF)](https://drive.google.com/file/d/10PyEAByxCzW850-u8awZEPhslYUn_F9J/view?usp=drivesdk) — includes graphs and mathematical methodology.

| Model | Language | Example result |
|---|---|---|
| Transformer performance | Python | 97.561% efficiency at rated load |
| Three-phase fault analysis | C++17 | 4.6188 kA symmetrical RMS fault current |
| Feeder voltage drop and losses | Python | 1.5935% voltage drop, 1200 W loss at 100 A |
| [Five-bus radial distribution load flow](radial-loadflow/) | MATLAB | Voltage profiles, branch losses and load sensitivity |
| [DC motor speed control](simulink-dc-motor/) | Simulink | PI feedback and load disturbance response |

## Project structure

| File | Purpose |
|---|---|
| [transformer.py](transformer.py) | Transformer load, loss and efficiency calculations |
| [fault.cpp](fault.cpp) | Three-phase fault current and nominal breaker capacity comparison |
| [feeder.py](feeder.py) | Balanced three-phase feeder voltage drop and resistive losses |
| [test_models.py](test_models.py) | Python numerical verification and input validation |
| [transformer_results.csv](transformer_results.csv) | Reference transformer results |
| [feeder_results.csv](feeder_results.csv) | Reference feeder results |
| [fault_results.txt](fault_results.txt) | Reference fault analysis output |
| [test_results.txt](test_results.txt) | Recorded software test results |

## Mathematical methodology

- **Transformer:** output power = rated apparent power × power factor × load fraction; total losses = core losses + rated copper losses × load fraction²; efficiency = output power / (output power + total losses) × 100%.
- **Three-phase fault:** symmetrical RMS fault current = line-to-line voltage / (√3 × magnitude of per-phase Thevenin impedance).
- **Feeder:** approximate line-to-line voltage drop = √3 × current × (R cos φ + X sin φ); three-phase resistive losses = 3 × current² × R. R and X are per-phase values for the full feeder length.

## Reproduce results

Python 3 standard library and a C++17 compiler are required.

```sh
python transformer.py
python feeder.py
python test_models.py
g++ -std=c++17 -Wall -Wextra -O2 fault.cpp -o fault
./fault --test
./fault 400 .03 .04 6
```

The recorded verification results contain eight passing Python tests and six passing C++ checks. Tests cover reference calculations, scaling relationships and invalid input rejection. Use the commands above to reproduce the results. The numerical outputs in the summary table are rounded from the reference calculations.

## Model assumptions

- Transformer: fixed voltage, power factor, temperature and core loss; winding losses scale with squared load fraction. Rated capacity 100 kVA, power factor 0.8, core loss 500 W, rated copper loss 1500 W. Overload calculations are analytical only.
- Feeder: balanced three-phase radial approximation with lagging power factor; per-phase resistance and reactance are scaled by length. Example uses 400 V, 100 A, power factor 0.8, 0.1 km, 0.4 ohm/km resistance and 0.08 ohm/km reactance.
- Fault: symmetrical RMS three-phase bolted fault with per-phase Thevenin impedance. Example uses 400 V and 0.03+j0.04 ohm. Breaker comparison is limited to nominal interrupting capacity.

## Scope

The models use synthetic input parameters and are intended for computational analysis and demonstration. Actual equipment selection and protection design require validated installation data, applicable standards and qualified engineering review.

## MATLAB distribution study

See [Radial Distribution Load Flow](radial-loadflow/) for the backward/forward sweep solver, load sweep plots and verification checks. Run the study and tests in base MATLAB.

MATLAB Online execution of the combined five-bus load sweep confirmed eight numerical verification checks. The standalone invalid-input test remains unverified in MATLAB.

## Simulink control systems study

See [DC Motor Speed Control](simulink-dc-motor/) for the native model generator and verification routine. The equivalent combined script was executed in Simulink Online and all five verification checks passed.
