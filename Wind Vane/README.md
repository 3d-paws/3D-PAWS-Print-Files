# Wind Vane print files

The wind vane measures wind direction. The wind turns the rotor. A magnet in
the flywheel turns with it, just above a magnetic angle sensor board, which
reports the angle. The pointer ring is set so the reading is zero when the vane
points north.

The file names match the parts list in the Wind Vane Assembly Manual. Use the
manual for the step-by-step build.

## Which version to print

There are three versions, depending on your sensor board and shaft. Most parts
are the same for all three.

| | Main | Older sensor board | Older sensor board, no set screw |
|---|---|---|---|
| Sensor board | Adafruit AS5600 | AMS AS5600 | AMS AS5600 |
| Shaft | 12 mm nylon M6 set screw (purchased) | 12 mm nylon M6 set screw (purchased) | `Older sensor board/Printed shaft/fallback shaft.stl` |
| Rotor | `rotor.stl` | `rotor.stl` | `Older sensor board/Printed shaft/fallback rotor.stl` |
| Flywheel | `flywheel.stl` | `Older sensor board/flywheel.stl` | Part of the printed shaft |
| Base | `base.stl` | `Older sensor board/base.stl` | `Older sensor board/base.stl` |

The printed shaft tends to break along the threads, so use it only when the
nylon set screw isn't available.

### Parts for every version

| File | Part |
|---|---|
| `body.stl` | Housing for the bearing holder (same part as the Anemometer's) |
| `bearing holder.stl` | Holds the MR106 bearing (same part as the Anemometer's) |
| `flat cover.stl` | Cover that presses onto the base |
| `pointer ring.stl` | Pointer ring, set to north during deployment |
| `clamp bolt.stl` | Locks the pointer ring in place |
| `connector cover.stl` | Hot-glued over the sensor's wires (also called the glue cover) |

### Tools

| File | Use |
|---|---|
| `Tools/zeroing clip.stl` | Holds the rotor and pointer ring together while setting zero |
| `Tools/solar noon alignment cap.stl` | Points the vane to true north at solar noon |

`full vane.3mf` has the parts laid out for Bambu printers, one build plate per
version. It still uses the old file names.

## Old files

`Archive/` has the same STLs under their old names, from before they were
renamed to match the manual. It also has two files that were replaced:
`bearing holder with notes.stl` (replaced by the Anemometer's bearing holder) and
`rotor.stl` (the old fallback rotor).
