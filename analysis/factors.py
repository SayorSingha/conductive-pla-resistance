"""Independent balanced two-level factorial check using only Python."""
from itertools import combinations, product
from pathlib import Path
from statistics import mean, stdev

raw = Path(__file__).with_name("resistance.m").read_text().split("data = [")[1].split("]")[0]
rows = [list(map(float, r.split())) for r in raw.strip().splitlines()]
assert len(rows) == 8 and all(len(row) == 3 for row in rows)
names = ["Infill", "Layer height", "Middle length"]
levels = [(15, 100), (0.20, 0.28), (10, 20)]
# Infill alternates fastest in the MATLAB table.
signs = [s[::-1] for s in product((-1, 1), repeat=3)]
for s, row in zip(signs, rows):
    settings = tuple(pair[v > 0] for pair, v in zip(levels, s))
    print(settings, f"mean {mean(row):.2f} ohm, SD {stdev(row):.2f}")
mse = sum((y - mean(row))**2 for row in rows for y in row) / 16
for size in (1, 2, 3):
    for axes in combinations(range(3), size):
        def sign(s):
            return (-1)**sum(s[i] < 0 for i in axes)
        low, high = [mean(y for s, row in zip(signs, rows) if sign(s) == j
                          for y in row) for j in (-1, 1)]
        effect = high - low
        print(" × ".join(names[i] for i in axes), f"effect {effect:.3f} ohm, F(1,16) = {6*effect**2/mse:.3f}")
        if axes == (0,):
            print(f"{low:.2f} to {high:.2f} ohm, {100*(1-high/low):.2f}% lower")
