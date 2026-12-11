# Radiation Shield print files

The radiation shield keeps the sun off the temperature, humidity and pressure
sensors while letting air flow past them. It is a stack of cone-shaped leaves
that screw together on a base. The sensor boards sit inside on a wiring
harness, which runs out through the base's side arm.

The file names match the parts lists in the Radiation Shield Assembly and
Radiation Shield Wiring manuals. Use the manuals for the step-by-step build.

## Shield (`RS Assembly/`)

| File | Part | How many |
|---|---|---|
| `top leaf.stl` | The roof; screws on last | 1 |
| `closed leaf.stl` | Goes just under the top leaf | 1 |
| `open leaf.stl` | Most of the stack; the sensors sit on the first one's spokes | 5 |
| `center screen.stl` | Insect screen that goes on after the sensors | 1 |
| `screen ring.stl` | Flat insect screen between the lower leaves | 2 |
| `base.stl` | The bottom; the cable comes out through its side arm | 1 |
| `locking threads.stl` | Super glued onto the base's side arm | 1 |
| `base cover.stl` | Presses on under the base | 1 |

`rs full.3mf` has the shield parts laid out for Bambu printers. It still uses
the old file names.

## Wiring harness (`Wiring/`)

| File | Part | How many |
|---|---|---|
| `sensor mount.stl` | Holds one sensor board | 3 |
| `glue cover.stl` | Frame over each board, filled with hot glue | 3 |
| `pressure breather.stl` | Keeps glue off the pressure sensor (BMP390 or BMP581) | 1 |
| `temperature breather.stl` | Keeps glue off the temperature sensor (MCP9808) | 1 |
| `humidity breather.stl` | Keeps glue off the humidity sensor (SHT31) | 1 |
| `Tools/coating cover.stl` | Covers a sensor while the board is brushed with conformal coating | 3 |

`sensor holders.3mf` has the wiring parts laid out for Bambu printers. It
still uses the old file names and has the old glue cover on it.

## Old files

Each folder's `Archive/` has the same STLs under their old names, from before
they were renamed to match the manuals. `Wiring/Archive/QT glue cover.stl` is
the older glue cover that `glue cover.stl` replaced.
