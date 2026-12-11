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

Since 12/7/26 both flywheels have a deeper magnet pocket, so the magnet sits
flush with the bottom face instead of standing proud (3.3 mm deep for the main
flywheel, 2.6 mm for the older board's). The old flywheels are in `Archive/`.

Since 12/11/26 `rotor.stl` and `flywheel.stl` have a true M6 x 1 thread for the
nylon set screw, and the screw hole in each has a floor:
- Turn the screw in by hand until it stops. At that point the rotor and flywheel
  each just touch the bearing. Don't force it past that.
- The rotor's old thread was a scaled-up M5 thread that the screw had to cut its
  own way into.
- The flywheel is now 13 mm tall and 8.8 mm across its shaft.
- Both were test printed in ASA. The older board's flywheel hasn't changed.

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
| `Tools/magnet press cap.stl` | Magnet press, cap: pushes the magnet into the flywheel and stops when it's flush |
| `Tools/magnet press sleeve.stl` | Magnet press, sleeve: slides over the shaft and bears on the flywheel disc. Squeeze cap and sleeve in a vise. Needed only if the magnet is too tight to press in by hand. Its bore is 9.4 mm since 12/11/26, to fit the 8.8 mm flywheel shaft |

`full vane.3mf` has the parts laid out for Bambu printers, one build plate per
version. It still uses the old file names.

## Old files

`Archive/` has the same STLs under their old names, from before they were
renamed to match the manual. It also has two files that were replaced:
`bearing holder with notes.stl` (replaced by the Anemometer's bearing holder) and
`rotor.stl` (the old fallback rotor).

Replaced 12/11/26, in `Archive/`:
- `rotor for nylon threads.stl`: the rotor before the M6 thread.
- `flywheel flush magnet (12-7).stl`: the flywheel before the M6 thread.
- `magnet press sleeve (12-7, 8.6 mm bore).stl`: the sleeve for the old 8 mm flywheel
  shaft. It still fits the older board's flywheel, but so does the new one.

The one-piece `wind vane magnet press tool.stl` that was in the top-level `Tools`
folder was replaced by the two-piece magnet press above. It is in `Tools/Archive/`.
