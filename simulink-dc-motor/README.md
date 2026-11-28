# DC Motor Speed Control — Simulink

Closed-loop PI speed regulation of a brushed DC motor with a step load disturbance. The standard Simulink block model uses an electrical/mechanical state-space plant, feedback, separate proportional and integral paths and logged outputs.

## Equations

- L di/dt = v - Ri - Ke*w
- J dw/dt = Kt*i - b*w - Tload
- v = Kp*(reference-w) + Ki*integral(reference-w)

Parameters: R=1 ohm, L=0.5 H, J=0.01 kg m², b=0.1 N m s/rad, Ke=Kt=0.1 in SI units. Kp=20, Ki=40, target=10 rad/s, load step=0.1 N m at 3 s.

## Run

Requires MATLAB and Simulink. Place the three .m files in the same folder and run:

```matlab
build_simulink_model
verify_simulink
```

The first command creates dc_motor_pi.slx. The second runs the model, compares speed and current to an independent MATLAB ODE integration and plots both signals. Open the Speed scope to inspect the feedback response.

## Reference results

The analytical post-disturbance equilibrium is 10 rad/s, 11 A, 12 V. The combined model-building and verification script was executed in Simulink Online. All five checks passed, with final speed 10.0000 rad/s and armature current 11.0000 A. The model uses illustrative parameters and ideal voltage actuation (initial command 200 V); a physical drive would require voltage/current limits, anti-windup and controller retuning.
