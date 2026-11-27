# Electrical engineering simulations

Python and C++ demonstration projects for computational electrical engineering, developed with AI assistance using illustrative inputs.

[Engineering portfolio (PDF)](https://drive.google.com/file/d/10PyEAByxCzW850-u8awZEPhslYUn_F9J/view?usp=drivesdk) — includes graphs and mathematical methodology.

| Model | Language | Example result |
|---|---|---|
| Transformer performance | Python | 97.561% efficiency at rated load |
| Three-phase fault analysis | C++17 | 4.6188 kA symmetrical RMS fault current |
| Feeder voltage drop and losses | Python | 1.5935% voltage drop, 1200 W loss at 100 A |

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

Eight Python tests and six C++ checks passed locally. Reference results are included in the CSV and text files.

## Model assumptions

- Transformer: fixed voltage, power factor, temperature and core loss; winding losses scale with squared load fraction. Rated capacity 100 kVA, power factor 0.8, core loss 500 W, rated copper loss 1500 W. Overload calculations are analytical only.
- Feeder: balanced three-phase radial approximation with lagging power factor; per-phase resistance and reactance are scaled by length. Example uses 400 V, 100 A, power factor 0.8, 0.1 km, 0.4 ohm/km resistance and 0.08 ohm/km reactance.
- Fault: symmetrical RMS three-phase bolted fault with per-phase Thevenin impedance. Example uses 400 V and 0.03+j0.04 ohm. Breaker comparison is limited to nominal interrupting capacity.

## Scope

These are educational computational demonstrations using synthetic data, not employer projects or field measurements. Actual equipment selection and protection design require validated installation data, applicable standards and qualified engineering review.
