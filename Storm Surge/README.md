# Storm Surge Gauge print files

The storm surge gauge measures the water level with a Maxbotix ultrasonic
sensor that looks down at the water. A long horn on the sensor narrows the
beam, so waves and walls don't disturb it. The sensor hangs from a ball joint
(the swivel) under a 2 in PVC elbow, so it can be levelled at the site. The
stream gauge uses the same parts with a shorter sensor cover.

The file names match the parts table in the Storm Surge Gauge Assembly manual
(2026 draft). Use the manual for the step-by-step build.

This folder was called `Stream Gauge` until 12/7/26.

## What to print

| File | Part | How many | Manual steps |
|---|---|---|---|
| `glue tray.stl` | Seals the sensor's soldered pins with hot glue | 1 | 8, 9 |
| `swivel lock nut.stl` | Holds the swivel ball in the swivel threads | 1 | 10, 12, 18, 24 |
| `swivel.stl` | Ball joint; screws onto the sensor | 1 | 11, 12, 17 |
| `swivel cover.stl` | Closes the end of the swivel | 1 | 12, 13 |
| `swivel threads.stl` | The cup the swivel ball sits in; glued into the elbow | 1 | 14 to 18 |
| `upper clamping ring.stl` | Clamps the sensor cover to the elbow | 1 | 14, 15, 19, 20 |
| `sensor cover.stl` | Covers the sensor and its long horn (storm surge) | 1 | 19 to 21, 25 |
| `clamping bolt.stl` | Holds the sensor cover on | 3 | 20, 21, 25 |

For the **stream gauge**, print `stream gauge sensor cover.stl` (shorter, for
the sensor without the horn) instead of `sensor cover.stl`.

`stream or storm gauge.3mf` is the Bambu Studio print layout. It still uses
the old file names (see below).

`2in pipe hose clamp mount fitting socket.stl` is not in the manual.

### Tools
The leveling tool is `stream leveling tool.stl` in the repo's `Tools` folder
(manual steps 22 to 24).

## Renamed 12/7/26

| File | Was |
|---|---|
| `swivel threads.stl` | `2 in internal swivel threads.stl` |
| `upper clamping ring.stl` | `upper clamping ring for 2 in pipe.stl` |
| `sensor cover.stl` | `storm surge sensor shield.stl` |
| `stream gauge sensor cover.stl` | `sensor shield.stl` |
| `clamping bolt.stl` | `shield bolt.stl` |

The shapes did not change.
