# Generator of moire (merged) photonic lattices

Create the supercell of two overlaid lattices with commensurate periods and export it for simulation.

![Output of the example](example.png)

## Background

Overlaying lattices with periods a and aR/(R-1) gives a pattern that repeats after R periods. Such moire lattices have flat bands and strongly confined modes. This tool produces the coordinates of every hole, ready for a solver.

## Requirements

- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.
- Everything else is in this repository.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

Choose square or hexagonal, the integer R and an optional shift. The example writes CSV, MPB (`.ctl`) and Lumerical (`.lsf`) files.

## Files

| File | Content |
|---|---|
| `example.png` | figure made by the example |
| `export_lattice.m` | Write a supercell to CSV, an MPB control file and a Lumerical script. |
| `hex_R8.csv` | table made by the example |
| `hex_R8.ctl` | merged hex lattice, R = 8. Run: mpb eps-cyl=12 eps-bg=1 hex_R8.ctl |
| `hex_R8.lsf` | merged hex lattice, R = 8 (Lumerical FDTD). Set a, height and index first. |
| `moire_lattice.m` | Supercell of a merged (moire) lattice made of two lattices with |
| `plot_lattice.m` | Draw tiles x tiles supercells; the dashed line is one supercell. |
| `run_example.m` | example |
| `test_tool.m` | automatic checks |

## Functions: inputs and outputs

```text
export_lattice(c,r1,r2,base)
  EXPORT_LATTICE  Write a supercell to CSV, an MPB control file and a Lumerical script.
     r1, r2 cylinder radii (units of a) of the two lattices; base output file name.

c = moire_lattice(lattice,R,shift)
  MOIRE_LATTICE  Supercell of a merged (moire) lattice made of two lattices with
     periods a = 1 and a2 = R/(R-1), which coincide every R*a (R integer >= 2).
     lattice 'square' or 'hex'; shift offset of lattice 2 in units of a2 along
     the two basis vectors (default [0 0]: sites coincide at the origin;
     [0.5 0.5] centres a site of one lattice on a void of the other).
     c.pos1, c.pos2 site positions (R^2 and (R-1)^2 per supercell), c.A supercell
     vectors (rows), c.b unit basis vectors, c.f1, c.f2 supercell-fractional sites

plot_lattice(c,r1,r2,tiles)
  PLOT_LATTICE  Draw tiles x tiles supercells; the dashed line is one supercell.
```

## Checks

Site count R^2 + (R-1)^2 and nearest-neighbour distances of both lattices, with periodic boundaries.

## Limits

Aligned lattices of different period, not twisted ones. Overlapping holes are left to the solver to merge.

## Origin

- Author: G. Alagappan
- Original codes: 2015 to 2017
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2015 to 2017; rewritten or packaged in December 2026.

## Please cite

If you use this code in your work, please cite:

- G. Alagappan and C. E. Png, "Wave Localizations in Merged Lattice", Scientific Reports 6, 31620 (2016). https://doi.org/10.1038/srep31620

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
