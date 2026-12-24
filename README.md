# Designing a Low-Resistance Path in 3D-Printed Conductive PLA

When a printed part doubles as an electrical connection, its geometry determines how much material carries current and how far the current travels. **How much can we lower resistance by changing the print settings and geometry while using the same spool of filament?**

I analyzed measurements from **24 separate ProtoPasta conductive PLA prints** in MATLAB. We varied infill, layer height and the length of the conductive section to identify which design choices made the biggest difference.

Increasing infill from 15% to 100% reduced mean resistance **from 171.68 Ω to 66.10 Ω**, a **61.5% decrease**. At each of the four combinations of length and layer height, the fully filled specimens had lower mean resistance.

<img src="media/specimens.png" width="380" alt="Short and long printed specimens with brass inserts">

*The brass inserts form the electrical contacts at either end of the short and long specimens.*

## Experimental design

We kept the filament constant and tested every combination of three factors at two levels each. That gave us eight configurations. We printed three separate specimens per configuration so the results would capture variation between prints.

| Factor | Low setting | High setting | Why vary it? |
| --- | ---: | ---: | --- |
| Infill | 15% | 100% | Change the amount of conductive material in the current path. |
| Middle section length | 10 mm | 20 mm | Change the distance current travels between the ends. |
| Layer height | 0.20 mm | 0.28 mm | Test whether changing how the layers are deposited affects resistance. |

I compared the mean and sample standard deviation for each configuration. The end-to-end measurements include contact resistance, so the results describe the complete printed connection.

![Individual resistance measurements and group means](media/prints.png)

*Individual measurements and group means show the spread within each print configuration.*

## Results and repeatability

| Change | Mean change in resistance across the other settings |
| --- | ---: |
| Infill, 15% to 100% | −105.58 Ω |
| Middle section, 10 to 20 mm | +43.93 Ω |
| Layer height, 0.20 to 0.28 mm | +3.15 Ω |

Each change in the table compares 12 prints at the high setting with 12 at the low setting. The other two factors are equally represented in both groups.

The largest print-to-print spread occurred at 15% infill, 0.28 mm layers and a 10 mm middle section. The three prints measured 187.2, 125.0 and 130.5 Ω, giving a sample standard deviation of 34.43 Ω. I retained all three measurements in the analysis.

## Design recommendation

For a low-resistance connection using this filament, I’d start with **100% infill and the shortest practical conductive path**. Full infill uses more material, so shortening the path is especially useful when material use matters.

At 100% infill and a 0.20 mm layer height, shortening the middle section from 20 mm to 10 mm reduced mean resistance from 82.10 Ω to 55.70 Ω. Layer height was a less reliable adjustment. Increasing it raised mean resistance at 15% infill and lowered it at 100%.

## Reproduce the analysis

The [MATLAB script](analysis/resistance.m) contains all 24 measurements. It plots the group means and computes a three-factor analysis of variance using the balanced design. Each main effect and interaction has one degree of freedom. Variation among prints within the eight groups supplies the 16 error degrees of freedom. The calculation runs in base MATLAB.

In MATLAB, run `run('analysis/resistance.m')` from the repository root.

Run `python3 analysis/factors.py` for a [standard-library check](analysis/factors.py) of group means, sample standard deviations and effects.

## Repository structure

```text
README.md
analysis/
  factors.py
  resistance.m
media/
  prints.png
  specimens.png
```
