# Rain Gauge Calibration print files

Parts for the rig used to calibrate each tipping bucket rain gauge, and the
file for the calibrated rim. See the Rain Gauge Calibration manuals.

| File | Part |
|---|---|
| `small funnel.stl` | Used in place of the gauge's funnel during calibration |
| `inspection cover.stl` | Cover with windows, used in place of the gauge's cover |
| `drip controller.stl`, `drip controller mount.stl`, `drip controller piston.stl` | Drip controller (pump method) |
| `flow control securing nut.stl` | Holds the flow control in the reservoir (drip regulator method); the flow control itself is in `large reservoir flow control.3mf` |
| `CF valve top.stl`, `CF valve bottom.stl`, `drip bolt.stl` | Constant flow valve |
| `universal clamp for 1 in pipe.stl` | Pipe clamp for the rig |

## The rim

`rim master fixed funnel.scad` makes the rim for one gauge. After calibrating,
open it in OpenSCAD, change only `radius` and `gauge_id` at the top (the
calibration spreadsheet gives the radius), and export the STL.

`calibration parts.3mf` and `large reservoir flow control.3mf` have the parts
laid out for Bambu printers. They still use the old file names.

## Old files

`Archive/` has the same STLs under their old names, from before they were
renamed to match the manual.
