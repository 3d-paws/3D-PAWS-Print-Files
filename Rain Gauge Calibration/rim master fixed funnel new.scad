// =============================================================
// 3D-PAWS Rain Gauge - Calibrated Rim
// =============================================================
//
// PURPOSE:
//   This file generates the calibrated rim for the tipping bucket
//   rain gauge. The rim diameter is calculated during the calibration
//   process to ensure the gauge tips at exactly 0.2mm of rain.
//
// HOW TO USE THIS FILE:
//   1. Complete the calibration procedure as described in the manual.
//   2. Get the rim radius from your calibration:
//        - dyn_rain_cal.py: "rim_radius_mm" in result.json (also on
//          the calibration certificate), or
//        - the "Rim Radius Calculation" spreadsheet.
//   3. Update ONLY the 'radius' and 'gauge_id' variables below
//      ('shrinkage_pct' only for a non-standard printer setup).
//   4. Export as STL: File > Export > Export as STL.
//   5. After printing, check the size with the rim check sheet
//      (rim_check_sheet.py). Its table gives the shrinkage to use.
//
// *** DO NOT change any other values in this file. ***
// =============================================================


// --- CALIBRATED RADIUS (mm) ---
// *** UPDATE THIS VALUE ***
// Replace the number below with the radius from your calibration
// (e.g. the manual example gives 99.19852).
// Copy the value to at least 2 decimal places for accuracy.
// This is the INNER radius of the opening at the top of the rim.
radius = 100.49;

// --- GAUGE ID (printed on the rim) ---
// *** UPDATE THIS VALUE ***
// Name of the gauge this rim was calibrated for.
gauge_id = "greg";

// --- PRINTER SHRINKAGE (%) ---
// Printed parts come out slightly small as the plastic cools. The rim
// is drawn this much bigger so it shrinks to the calibrated size.
// 0.37 is for the standard 3D-PAWS printer, filament and print settings
// (measured on the greg 1-3 rims). Leave it as is with that setup.
// Check the first rim a site prints with the rim check sheet; change
// this only for a different printer, filament or print settings, using
// the shrinkage from the sheet. Use 0 to print at exactly 'radius'.
shrinkage_pct = 0.37;



//==================================================================

// --- RIM GEOMETRY (DO NOT CHANGE BELOW THIS LINE) ---

// --- PRINT RADIUS ---
// The radius actually drawn: the calibrated radius enlarged for shrinkage.
// Only the top opening is enlarged; the base ring keeps its fit on the
// gauge body (it has always printed to fit as drawn).
r_print = radius / (1 - shrinkage_pct / 100);
echo(str("Calibrated radius ", radius, " mm, printed at ", r_print,
         " mm (shrinkage ", shrinkage_pct, " %)"));

// --- SMOOTHNESS SETTING ---
// Circles are drawn as polygons with their corners on the circle,
// so the opening is slightly smaller than a true circle:
// 100 sides = 0.07% less area, 360 sides = 0.005%.
$fn = 360;

// Outer funnel cone: tapers outward from the base to the print radius.
// The inner cutout overshoots 1 mm at each end so the cut is clean, with
// its taper matched to the cone so the inner radius is exactly 86 mm at
// the bottom and exactly 'r_print' at the top edge (z = 80).
cone_k = (r_print - 86) / 80;   // inner radius growth per mm of height

translate([0, 0, 7.9])
difference() {
    cylinder(80, 88, r_print + 2);                                      // outer wall of funnel cone
    translate([0, 0, -1]) cylinder(82, 86 - cone_k, r_print + cone_k);  // inner cutout
}

// Base rim ring: the fixed-diameter collar that sits on the gauge body
difference() {
    cylinder(8, 88, 88);                          // outer rim cylinder
    translate([0, 0, -5]) cylinder(120, 86, 86);  // inner cutout
}


// --- GAUGE LABEL (raised text on outside of the flared cone) ---
// Label settings (cosmetic only - none of these affect the calibration)
label_height   = 7;     // mm up the cone from where it starts (cone is 80 tall)
label_size     = 7;     // text height in mm
label_spacing  = 6;     // distance between letters in mm (increase if letters touch)
label_raise    = 1;     // how far the text sticks out from the wall in mm
label_embed    = 1;     // how far the text sinks into the 2 mm wall (keep under 1.9)

label_text = gauge_id;

cone_dr    = r_print + 2 - 88;                   // outer radius growth over cone height
cone_tilt  = atan(cone_dr / 80);                 // wall lean angle
label_r    = 88 + cone_dr * label_height / 80;   // outer wall radius at label height
label_step = label_spacing / label_r * 180 / PI; // degrees between letters
n_chars    = len(label_text);

if (n_chars > 0)
    translate([0, 0, 7.9 + label_height])
    for (i = [0 : n_chars - 1])
        rotate([0, 0, (i - (n_chars - 1) / 2) * label_step])
            translate([0, -label_r, 0])
                rotate([cone_tilt, 0, 0])
                    rotate([90, 0, 0])
                        translate([0, 0, -label_embed])
                            linear_extrude(label_embed + label_raise)
                                translate([0, -label_size / 2])
                                    text(label_text[i], size = label_size,
                                         halign = "center", valign = "baseline",
                                         font = "Liberation Sans");
