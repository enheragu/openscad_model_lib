// Hinged cover for the touch buttons of an appliance, so that the cat does not turn it on and off
// when it walks over them.
//
// The buttons are in a raised area, 5 mm over the border of the top face. The base is glued on
// that border, around the end of the raised area: it fills the border from the outer edge to the
// step, and its top is level with the raised area. The lid lies on both and turns around a hinge
// on the outer edge. It does not touch the glass of the buttons:
// there is an air gap over it, so that a paw on the lid is too far for them. It ends before the
// grill.
//
// Measures come from two photos with a tape as reference, see README.md. Print the template
// first to check them.
//
// Print the base as exported and the lid upside down, no supports needed. The pin of the hinge
// is a piece of 1.75 mm filament.
//
// Axes: X from the outer end of the appliance to the grill, Y from front to back, Z up from the
// border. The origin is the corner of the outer outline, without its chamfer.

/** [Appliance, measured from the photos] **/
// Height of the raised area over the border
step_height = 5;
// Depth of the top face, and chamfer of its outer corners [x, y]
outer_depth = 144.3;
outer_chamfer = [25, 15.3];
// Raised area, its step is vertical: outer edge, front and back edges, and chamfer of its corners
plateau_x = 16.7;
plateau_y = [17.7, 127.2];
plateau_chamfer = [19.2, 12];
// Glass of the buttons
glass_x = [24.3, 62.1];
glass_y = [25.4, 119.4];
glass_chamfer = [13.5, 8.6];
// Start of the frame of the grill. Its slats start at 66.9 and the holes at 76.4
grill_x = 63.3;
// Corners between chamfers and edges are rounded: outer outline and raised area. Approximate
outer_rounding = 6;
plateau_rounding = 4;

/** [Cover] **/
// Where lid and base end, before the slats of the grill
cover_end = 63.5;
lid_thickness = 4.5;
// Gap between lid and glass: the further the paw, the less the buttons notice it
air_gap = 2;
// Margin of the gap around the glass
glass_margin = 1;
// Width of glass, next to the grill, on which the lid rests. It is far from the buttons
glass_rest = 2;
// How far the cover stays inside the outer edge of the appliance, 0 to end flush with it
edge_inset = 0;
// Gap between the base and the step of the raised area, the slit seen from above
step_clearance = 0.4;
// Chamfer of the bottom edge of the base against the step: room for the first layer, that
// spreads a bit, and for a rounded corner at the foot of the step
foot_chamfer = 0.6;
// Thickness of the double sided tape under the base, 0 for glue
adhesive = 0;
// Chamfer under the end of the lid, to lift it with a finger: [length, height]
grip = [30, 3];
// Rounding of the corners at the end of lid and base
end_rounding = 2;
// Chamfer of the top edge of the lid. It is the face on the bed
top_chamfer = 0.8;

/** [Hinge] **/
knuckle_d = 6.5;
// Odd number: the base has the ones at both ends
knuckles = 7;
hinge_clearance = 0.4;
// The pin is a piece of filament
pin_d = 1.75;
// Extra diameter of the holes of the pin: tight in the base, loose in the lid. Horizontal holes
// print narrower: with 0.15 in the base the filament did not go in
pin_fit = [0.4, 0.65];

/** [Other] **/
part = "assembly"; // [assembly, open, print, base, lid, template]
// Angle of the lid in the open assembly. It stops at about 135
open_angle = 110;
// Length of the appliance shown in the assemblies
appliance_length = 120;
// The template is a flat copy of the base, with a rim as high as the base against the step
template_thickness = 1;
template_width = 3;
// Small quantity to ensure cutting through
epsilon = 0.1;
$fn = 60;

lid_top = step_height + lid_thickness;
knuckle_r = knuckle_d/2;
c = hinge_clearance;
// Hinge axis [x, z]. Knuckles are level with the top of the lid
axis = [edge_inset + knuckle_r, lid_top - knuckle_r];
// Y where the axis meets the chamfers of the cover, that are edge_inset inside the outer ones
chamfer_norm = sqrt(1/pow(outer_chamfer[0], 2) + 1/pow(outer_chamfer[1], 2));
hinge_front = outer_chamfer[1]*(1 + edge_inset*chamfer_norm - axis[0]/outer_chamfer[0]);
hinge_y = [hinge_front, outer_depth - hinge_front];
knuckle_length = (hinge_y[1] - hinge_y[0])/knuckles;
function knuckle_y(i) = hinge_y[0] + i*knuckle_length;
// Material under the knuckles of the lid
base_floor = axis[1] - knuckle_r - c;
// The pin goes in from the front and stops before the back end
pin_end = hinge_y[1] - 2.5;

assert(knuckles % 2 == 1, "knuckles must be odd");
assert(base_floor - adhesive >= 1.5, "The base is too thin under the hinge: use thinner knuckles");
assert(air_gap <= lid_thickness - 1.6, "The lid is too thin over the gap");
assert(cover_end < grill_x + 3.6, "The lid would cover the slats of the grill");

echo(str("Cover: ", cover_end - edge_inset, " x ", outer_depth - 2*edge_inset, " x ", lid_top - adhesive, " mm"));
echo(str("Pin: ", round(pin_end - hinge_y[0] + 3), " mm of filament"));


// Outline with the outer corners (x = x0) chamfered. It goes on to x_end
module chamfered_2d(x0, y, chamfer, x_end = 1000)
{
    polygon([[x0, y[0] + chamfer[1]], [x0 + chamfer[0], y[0]], [x_end, y[0]],
             [x_end, y[1]], [x0 + chamfer[0], y[1]], [x0, y[1] - chamfer[1]]]);
}

// Rounds convex and concave corners
module rounded_2d(r)
{
    offset(r = -r) offset(delta = r) offset(r = r) offset(delta = -r) children();
}

module outer_2d() rounded_2d(outer_rounding) chamfered_2d(0, [0, outer_depth], outer_chamfer);
module plateau_2d() rounded_2d(plateau_rounding) chamfered_2d(plateau_x, plateau_y, plateau_chamfer);
module glass_2d() chamfered_2d(glass_x[0], glass_y, glass_chamfer, glass_x[1]);

// Outline of lid and base
module cover_2d()
{
    rounded_2d(end_rounding) intersection()
    {
        offset(delta = -edge_inset) outer_2d();
        square([cover_end, outer_depth]);
    }
}

// Room for the raised area, with the chamfer at the bottom. Outline is convex, so hull works
module step_cut()
{
    translate([0, 0, foot_chamfer]) linear_extrude(step_height) offset(r = step_clearance) plateau_2d();
    hull()
    {
        translate([0, 0, foot_chamfer]) linear_extrude(epsilon) offset(r = step_clearance) plateau_2d();
        translate([0, 0, -epsilon]) linear_extrude(epsilon) offset(r = step_clearance + foot_chamfer + epsilon) plateau_2d();
    }
}

// The lid rests on the frame of the glass, and on the glass only next to the grill
module air_gap_2d()
{
    intersection()
    {
        offset(r = glass_margin) glass_2d();
        translate([0, -epsilon]) square([glass_x[1] - glass_rest, outer_depth + 2*epsilon]);
    }
}

// Outline of the cover extruded to the top of the lid, with the top edge chamfered. Outline is
// convex, so hull works
module cover_prism()
{
    translate([0, 0, -epsilon]) linear_extrude(lid_top - top_chamfer + epsilon) cover_2d();
    hull()
    {
        translate([0, 0, lid_top - top_chamfer]) linear_extrude(epsilon) cover_2d();
        translate([0, 0, lid_top - epsilon]) linear_extrude(epsilon) offset(delta = -top_chamfer) cover_2d();
    }
}

// Cylinder on the hinge axis, from y0 to y1
module on_axis(r, y0, y1)
{
    translate([axis[0], y0, axis[1]]) rotate([-90, 0, 0]) cylinder(r = r, h = y1 - y0);
}

// Y range of knuckle i. Knuckles at the ends go past the chamfers, the cover outline cuts them
function knuckle_range(i, gap) = [i == 0 ? -epsilon : knuckle_y(i) + gap/2,
                                  i == knuckles - 1 ? outer_depth + epsilon : knuckle_y(i+1) - gap/2];

// Base without the hinge
module base_body()
{
    difference()
    {
        translate([0, 0, adhesive]) linear_extrude(step_height - adhesive) cover_2d();
        translate([0, 0, adhesive]) step_cut();
    }
}

module base()
{
    difference()
    {
        union()
        {
            base_body();
            // Even knuckles
            intersection()
            {
                cover_prism();
                for (i = [0:2:knuckles-1]) let(y = knuckle_range(i, c)) on_axis(knuckle_r, y[0], y[1]);
            }
        }
        // Room for the odd knuckles, those of the lid, also while they turn
        for (i = [1:2:knuckles-1]) let(y = knuckle_range(i, -c)) on_axis(knuckle_r + c, y[0], y[1]);
        // Pin
        on_axis((pin_d + pin_fit[0])/2, -epsilon, pin_end);
    }
}

module lid()
{
    difference()
    {
        intersection()
        {
            cover_prism();
            union()
            {
                // Nothing of the lid but its knuckles goes past the axis, or it would hit the base
                // when opened
                translate([axis[0], -epsilon, step_height]) cube([cover_end, outer_depth + 2*epsilon, lid_thickness]);
                for (i = [1:2:knuckles-1]) let(y = knuckle_range(i, c)) on_axis(knuckle_r, y[0], y[1]);
            }
        }
        // Room for the knuckles of the base
        for (i = [0:2:knuckles-1]) let(y = knuckle_range(i, -c))
            translate([-epsilon, y[0], step_height - epsilon])
                cube([axis[0] + knuckle_r + c + epsilon, y[1] - y[0], lid_thickness + 2*epsilon]);
        translate([0, 0, step_height - epsilon]) linear_extrude(air_gap + epsilon) air_gap_2d();
        // Grip, in the middle of the glass
        translate([0, (glass_y[0] + glass_y[1] + grip[0])/2, 0]) rotate([90, 0, 0]) linear_extrude(grip[0])
            polygon([[cover_end - grip[1], step_height - epsilon], [cover_end + epsilon, step_height - epsilon],
                     [cover_end + epsilon, step_height + grip[1]]]);
        on_axis((pin_d + pin_fit[1])/2, -epsilon, outer_depth + epsilon);
    }
}

// Rough model of the end of the appliance, to see the cover in place
module appliance(length = appliance_length)
{
    slats = 15;
    color("WhiteSmoke")
    {
        translate([0, 0, -30]) linear_extrude(30) intersection()
        {
            outer_2d();
            square([length, outer_depth]);
        }
        linear_extrude(step_height) intersection()
        {
            plateau_2d();
            square([length, outer_depth]);
        }
    }
    color("LightSteelBlue") translate([0, 0, step_height - 0.3]) linear_extrude(0.3 + epsilon) glass_2d();
    // Grill
    color("DimGray") translate([grill_x + 13, glass_y[0], step_height - 0.5])
        cube([length - grill_x - 13 + epsilon, glass_y[1] - glass_y[0], 0.5 + epsilon]);
    color("Gainsboro") for (i = [0:slats-1])
        translate([grill_x + 3.6, glass_y[0] + 3 + i*(glass_y[1] - glass_y[0] - 6)/(slats-1), step_height])
            rotate([0, 90, 0]) cylinder(d = 2, h = length - grill_x - 3.6, $fn = 12);
}

module cover(angle = 0)
{
    color("SteelBlue") base();
    color("LightSkyBlue")
        translate([axis[0], 0, axis[1]]) rotate([0, -angle, 0]) translate([-axis[0], 0, -axis[1]]) lid();
}

if (part == "assembly") { appliance(); cover(); }
else if (part == "open") { appliance(); cover(open_angle); }
else if (part == "base") translate([0, 0, -adhesive]) base();
else if (part == "lid") translate([0, 0, lid_top]) rotate([0, 180, 0]) lid();
else if (part == "print")
{
    translate([0, 0, -adhesive]) base();
    translate([-5, 0, lid_top]) rotate([0, 180, 0]) lid();
}
else if (part == "template") translate([0, 0, -adhesive]) intersection()
{
    base_body();
    union()
    {
        linear_extrude(adhesive + template_thickness) cover_2d();
        linear_extrude(step_height + epsilon) offset(r = step_clearance + template_width) plateau_2d();
    }
}
