# Anemometer print files

The anemometer is a three-cup wind speed sensor. The cups spin a rotor. Two
small magnets on the rotor pass a Hall-effect latch sensor (Honeywell SS451A),
and the data logger counts the rotations to get wind speed.

The file names match the parts list in the Anemometer Assembly Manual. Use the
manual for the step-by-step build.

## What to print

| File | Part | How many |
|---|---|---|
| `cup.stl` | Cup with its arm | 3 |
| `hub.stl` | Holds the cups. The nylon set screw threads into it | 1 |
| `skirt.stl` | Thin ring glued to the hub, keeps dust out of the bearing | 1 |
| `body.stl` | Housing for the bearing holder; twist-locks onto the base | 1 |
| `bearing holder.stl` | Holds the MR106 bearing (version 3) | 1 |
| `flywheel.stl` | Threads onto the set screw; holds the two magnets | 1 |
| `sensor holder.stl` | Holds the Hall-effect sensor | 1 |
| `base.stl` | Slides onto the pipe; the body locks onto it | 1 |

`full anemometer.3mf` has all the parts laid out for Bambu printers.

The shaft is a **12 mm nylon M6 set screw** (purchased). It screws into the hub
and runs through the bearing, and the flywheel threads onto it below the bearing.

### Fallback: no nylon set screw available

`Fallback - printed shaft/` has a version with a printed shaft instead of the set
screw. The printed shaft tends to break along the threads, so use it only when
the set screw isn't available.

| File | Use instead of |
|---|---|
| `fallback hub.stl` | `hub.stl` |
| `fallback shaft.stl` | The set screw **and** `flywheel.stl` (the magnets go in its base) |

## Old files

`Archive/` has the same STLs under their old names, from before they were
renamed to match the manual.

`hub.stl` and `base.stl` were re-exported 12/8/26 because slicers reported mesh
errors (non-manifold edges and reversed faces). The shapes are exactly the same.
The old hub is `Archive/threaded hub nylon threads.stl`; the old base is
`Archive/base before mesh fix.stl`.
