// =============================================================
// 3D-PAWS Rain Gauge Calibration - Pump mount for the end of a 1 in PVC pipe
// =============================================================
//
// The sleeve slides over the end of a level 1 in Schedule 40 PVC pipe and a
// hose clamp around it squeezes the slits closed. The Atlas EZO-PMP pump
// screws to the plate with its own two #4-40 x 1/2 in screws and nuts (the
// nuts sit in the hexagonal pockets on the sleeve side) and hangs below the
// pipe: head facing out, motor running back under the pipe, parallel to it.
// The two mounting holes are one above the other, so the hoses point down.
//
// Print it plate down, sleeve up: no supports. PETG is a good choice.
// Pump dimensions: EZO-PMP datasheet, Atlas Scientific, page 4.
// =============================================================

pipe_d     = 33.4 + 0.6;   // 1 in Schedule 40 pipe (33.4 mm) + room to slide on
sleeve_len = 22;           // room for a 1/2 in hose clamp band
plate_t    = 5;

sleeve_d = pipe_d + 6;                 // 3 mm wall
pipe_up  = 24 + 4 + sleeve_d / 2 + 1;  // pipe centre above the pump's, clear of the top nut
top      = pipe_up + sleeve_d / 2;     // top edge of the plate

$fn = 96;

difference() {
    union() {
        // plate, 45 wide, corners rounded (r = 5)
        hull() for (x = [-17.5, 17.5], y = [-25, top - 5]) translate([x, y, 0]) cylinder(r = 5, h = plate_t);
        // sleeve
        translate([0, pipe_up, 0]) cylinder(d = sleeve_d, h = plate_t + sleeve_len);
    }
    // pipe bore, stopping at the plate
    translate([0, pipe_up, plate_t]) cylinder(d = pipe_d, h = sleeve_len + 1);
    // motor hole (Atlas: 1 1/4 to 1 3/8 in)
    translate([0, 0, -1]) cylinder(d = 33, h = plate_t + 2);
    // pump screws, 48 mm apart one above the other (#4-40), with pockets for the 1/4 in nuts
    for (y = [-24, 24]) translate([0, y, 0]) {
        translate([0, 0, -1]) cylinder(d = 3.6, h = plate_t + 2);
        translate([0, 0, plate_t - 2.6]) cylinder(d = 6.7 / cos(30), h = 3, $fn = 6);
    }
    // four slits from the open end, so the hose clamp can squeeze the sleeve
    for (a = [45, 135, 225, 315]) translate([0, pipe_up, plate_t + 4]) rotate([0, 0, a])
        translate([0, -1, 0]) cube([sleeve_d, 2, sleeve_len]);
}
