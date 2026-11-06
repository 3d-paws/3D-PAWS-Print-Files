# Tipping Bucket Rain Gauge print files

The rain gauge measures rainfall. Rain runs through the funnel into a small
see-saw bucket, which tips each time one side fills. A magnet on the bucket
passes a sensor, and the data logger counts the tips. Each gauge is calibrated
so one tip equals 0.2 mm of rain (see `Rain Gauge Calibration`).

The file names match the parts lists in the Tipping Bucket Rain Gauge Assembly
manual. Use the manual for the step-by-step build.

## What to print

| File | Part | How many |
|---|---|---|
| `base.stl` | Base: pillars, sensor slot and grate | 1 |
| `bucket.stl` | Bucket | 1 |
| `counter balance.stl` | Glued under the bucket; holds the pivot rivets and the magnet | 1 |
| `4.5 stop.stl` | Stop: sets how far the bucket tips (standard size) | 2 |
| `3.5 stop.stl`, `5.5 stop.stl`, `6.5 stop.stl` | Other stop sizes, used during calibration | 2 of each |
| `sensor housing.stl` | Holds the sensor; filled with hot glue | 1 |
| `bucket retainer clip.stl` | Keeps the bucket in its bearings | 2 |
| `locking threads.stl` | Glued onto the base's cable tube | 1 |
| `cover.stl` | Cover, with "3D-PAWS" lettering | 1 |
| `fastener.stl` | Holds the cover onto the base | 2 |
| `funnel.stl` | Funnel | 1 |

The **rim** is printed after calibration, from `rim master fixed funnel.scad`
in `Rain Gauge Calibration`; each gauge gets its own size.

### Funnel screens (`Funnel screens/`)
Keep leaves and other debris out of the funnel: the horizontal screen, and the
vertical screen with its cap and support (`vertical filter.up3` has them laid out).

### Stabilizer (`Stabilizer/`)
Stops the gauge rocking in the wind (Building the Weather Station, steps 68-75):
`upper clamp.stl` holds the cover, `lower clamp.stl` goes on the station's 4-way tee.

### Tools
The tools for building the gauge are in the repo's `Tools` folder:
`sensor spacer.stl`, `rivet filing spacer.stl` and `rivet trimming spacer.stl`.

`full rain gauge.3mf` has the parts laid out for Bambu printers. It still uses
the old file names.

## Old files

`Archive/` has the same STLs under their old names, from before they were
renamed to match the manual.
