// Wall case for a Sony Reader PRS-T1 used as a control panel. Only the screen is seen: the logo and
// the row of buttons are under a lid, that opens downwards when they are needed.
//
// The base is stuck to the wall with double sided tape. The reader stands on it, and the frame is
// slides down over both, along two rails, until it clicks. The lid turns around two pins of 1.75 mm filament, and two pairs
// of magnets keep it closed. The bottom is open for the USB cable, and the power button of the
// reader is pressed from below, through a flexible arm of the base.
//
// Measures of the reader come from the drawings of its manual, and were checked with the printed
// template, see README.md.
//
// Print the base as exported, and frame and lid with the front face down. No supports needed.
//
// Axes, as the reader is measured: X from its center to the right, Y from its top edge down, and Z
// from the wall to the front. That is a mirrored system, so real() mirrors every part at the end.

/** [Reader, seen from the front] **/
// Width, height at the center, and thickness
reader = [110, 173, 8.9];
// The bottom edge is curved: how much shorter it is at the corners
reader_curve = 3;
reader_rounding = 2.5;
// Sunken frame of the screen: half of its width, top and bottom. The touch sensors are in it
sunken_x = 47;
sunken_y = [11.7, 142];
// Row of buttons under the logo
buttons_y = [157.5, 161.5];
// Center of the USB port and of the power button, from the center of the reader
usb_x = -8.4;
power_x = 24;
// Distance from the back face to the middle of both
ports_z = 3;
power_z = 3.7;
// How much the power button sticks out of the bottom edge, that is curved
power_out = 0.3;

/** [Case] **/
wall = 3.4;
// It is stuck to the wall, so it can be thin
base_thickness = 1.6;
// Gap around the reader: sides and top, front, and at the bottom, where it stands
gap = 0.5;
front_gap = 0.4;
rest_gap = 0.2;
// Thickness of the front
face = 3.3;
// How far the case goes under the reader: room for the USB plug
chin = 14.6;
// Gap between frame and lid, and at both sides of the lid
seam = 0.3;
lid_gap = 0.4;
// Chamfer of the outer edges, and of the ones around the screen
edge = 1.1;
window_chamfer = 1.2;
corner_r = 4;
// Holes in the base, to save plastic and to leave room behind the battery: [half width, top, bottom].
// What is left in the corners is for the tape
holes = [[24, 16, 153], [46, 62, 104]];

/** [Lid] **/
lid_thickness = 1.2;
// Radius of the hinge. The pins are filament
hinge_r = 2.6;
pin_d = 1.75;
// Extra diameter of the holes of the pins: tight in the base, loose in the lid
pin_fit = [0.4, 0.65];
pin_depth = 10;
// Diameter and height of the magnets, and what is added to their pockets
magnet = [4.8, 1.8];
magnet_fit = [0.3, 0.1];
magnet_x = 48.6;
// Inner end of the blocks where the reader stands
block_x = 43;
// Room under the edge of the lid, to lift it with a finger: [width, height, depth]
grip = [30, 0.7, 3];

/** [Rails of the frame] **/
// The frame slides down along two rails of the base. Parts of each rail, from the top of the reader:
// the click is in the space between them
rails = [[3, 68], [120, 133]];
// How much they stick out, and gap with the groove of the frame
rail = 1.6;
rail_gap = 0.25;
// Gap when the frame is in its place: both ends of the rails get tight in the last centimeter
rail_tight = 0.08;
// They are higher than the base: the back edges of the reader are rounded, and leave room for them
rail_height = 4;
// One click at each side, so that the frame does not go up alone: a bump in the middle of a thin bar
// of the base. Center, length and thickness of the bar
click_y = 94;
click_bar = [40, 2];
// How much it sticks out from the rail. More than 1.4*rail_gap, or it does not hold
click = 0.6;

/** [Power button] **/
// Arm that is pressed from below: thickness, height, and how much its end sticks out of the case
arm = [1.2, 7];
arm_out = 2.2;
// Gap between the arm and the button of the reader
arm_gap = 0.5;
// Width and height of its tip. Smaller than the button, that is 8.5 x 2.8, to push only the button
arm_tip = [5, 2];

/** [Cable tie] **/
// Two legs at the sides of the plug, under the lid. A cable tie goes around both and fixes the plug.
// Space between them, for the plug
plug_room = 14.4;
// Width and thickness of the legs
tie_leg = [4, 2.7];
// Width of the notches for the tie, and depth: [at the sides, at the back]
tie_width = 4.2;
tie_notch = [1, 1.4];

/** [Other] **/
part = "assembly"; // [assembly, open, exploded, section, base, frame, lid, template, check]
open_angle = 180;
// Pair of pieces that the check intersects: it has to be empty
check = "base_reader";
// How much the frame is lifted in the check
lift = 0;
// Small quantity to ensure cutting through
epsilon = 0.1;
$fn = 64;

in_x = reader[0]/2 + gap;
out_x = in_x + wall;
in_top = -gap;
out_top = in_top - wall;
bottom = reader[1] + chin;
split = sunken_y[1];
lip_z = base_thickness + reader[2] + front_gap;
front = lip_z + face;
plate_x = in_x - 0.2;
lid_x = in_x - lid_gap;
axis = [bottom - hinge_r, front - hinge_r];
// Corner blocks of the base: the reader stands on them, and they hold the magnets
block_z = axis[1] - hinge_r - 1.2;
ledge = 1.4;
ledge_z = base_thickness + reader[2] - 0.8;
pad_r = (magnet[0] + magnet_fit[0])/2 + 1.15;
// As far from the hinge as possible: next to the ledge of the reader
magnet_y = reader_bottom(magnet_x) + rest_gap + ledge + 0.7 + pad_r;
pad_z = block_z + 0.3;
rail_z = rail_height - rail - 0.1;

assert(block_z - magnet[1] - magnet_fit[1] >= 1.2, "The base is too thin under the magnets");
assert(magnet_x + pad_r < lid_x && magnet_x - magnet[0]/2 - 1 > block_x, "The magnets do not fit in the corners");
echo(str("Case: ", 2*out_x, " x ", bottom - out_top, " x ", front, " mm"));

function reader_bottom(x) = reader[1] - reader_curve*pow(2*x/reader[0], 2);

module real() mirror([0, 1, 0]) children();
module both_sides() for (m = [0, 1]) mirror([m, 0, 0]) children();
// Outline in the YZ plane, extruded along X from x0 to x1
module along_x(x0, x1) translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children();

module reader_2d(grow = 0)
{
    w = reader[0]/2;
    offset(r = grow) offset(r = reader_rounding) offset(delta = -reader_rounding)
        polygon(concat([[-w, 0], [w, 0]], [for (i = [40:-1:-40]) [i*w/40, reader_bottom(i*w/40)]]));
}

module box(x, y, z) translate([x[0], y[0], z[0]]) cube([x[1] - x[0], y[1] - y[0], z[1] - z[0]]);

// Middle of the cable tie: between the reader and the hinge
tie_y = reader[1] + 6;

// Outer shape of the case, with the front edges chamfered. Outline is convex, so hull works
module outer_2d() hull() for (x = [-1, 1], y = [out_top + corner_r, bottom - corner_r])
    translate([x*(out_x - corner_r), y]) circle(corner_r);
module outer()
{
    hull()
    {
        linear_extrude(front - edge) outer_2d();
        linear_extrude(front) offset(delta = -edge) outer_2d();
    }
}

/** Base **/

module plate_2d()
{
    difference()
    {
        translate([-plate_x, in_top + 0.2]) square([2*plate_x, reader_bottom(plate_x) - in_top + 1]);
        offset(r = 4) offset(delta = -4) for (h = holes) translate([-h[0], h[1]]) square([2*h[0], h[2] - h[1]]);
        // Bars of the clicks
        for (x = [-1, 1]) translate([x*(plate_x - click_bar[1] - 0.5), click_y])
            square([1, click_bar[0]], center = true);
    }
}

// Triangle that sticks out r from the base, from y0 to y1. Its ends are r0 and r1
module rail_part(y0, y1, r0, r1)
{
    module end(y, r) translate([plate_x, y, rail_z]) rotate([90, 0, 0]) linear_extrude(0.01)
        polygon([[-1, -r], [0, -r], [r, 0], [0, r], [-1, r]]);
    hull() { end(y0, r0); end(y1, r1); }
}

module base_rail()
{
    box([plate_x - click_bar[1], plate_x], [rails[0][0], rails[1][1]], [0, rail_height]);
    for (y = rails)
    {
        // Pointed at the top, to find the groove easily
        rail_part(y[0], y[0] + 5, 0.6, rail);
        rail_part(y[0] + 5, y[1], rail, rail);
    }
    // Tight end at the bottom. The one at the top is in the groove
    rail_part(rails[1][1] - 9, rails[1][1] - 3, rail, rail + (rail_gap - rail_tight)*sqrt(2));
    rail_part(rails[1][1] - 3, rails[1][1], rail + (rail_gap - rail_tight)*sqrt(2), rail);
    for (m = [-1, 1]) rail_part(click_y + 1.5*m, click_y + 5*m, rail + click, 0.6);
    rail_part(click_y - 1.5, click_y + 1.5, rail + click, rail + click);
}

// The same with the gap, open at the bottom
module frame_groove()
{
    r = rail + rail_gap*sqrt(2);
    tight = rail + rail_tight*sqrt(2);
    y = rails[0][0];
    rail_part(y - 1, y + 9, tight, tight);
    rail_part(y + 9, y + 15, tight, r);
    rail_part(y + 15, split + 1, r, r);
    rail_part(split - 4, split + 0.5, r, r + 0.5);
    for (m = [-1, 1]) rail_part(click_y + 1.7*m, click_y + 5.2*m, r + click - 0.2, r - 1.2);
    rail_part(click_y - 1.7, click_y + 1.7, r + click - 0.2, r + click - 0.2);
}

// Fits in a groove of the frame, so that its legs cannot open
module tongue(grow = 0)
{
    box([in_x + 1.1 - grow, in_x + 2.3 + grow], [split - 7 - 2*grow, split + 2], [-grow, 10 + 2*grow]);
}

module chin_side()
{
    difference()
    {
        union()
        {
            intersection()
            {
                outer();
                union()
                {
                    // Outer wall
                    box([in_x, out_x + 1], [split + seam, bottom + 1], [-1, front + 1]);
                    // Corner block
                    box([block_x, in_x + epsilon], [reader_bottom(plate_x) - 2, bottom + 1], [-1, block_z]);
                    // Ledge for the reader. Its back edges are rounded, so it is higher than the block
                    linear_extrude(ledge_z) intersection()
                    {
                        difference()
                        {
                            reader_2d(rest_gap + ledge);
                            reader_2d(rest_gap - epsilon);
                        }
                        translate([block_x, reader_bottom(plate_x) - 1]) square([in_x + epsilon - block_x, 20]);
                    }
                }
            }
            tongue();
        }
        translate([0, 0, base_thickness]) linear_extrude(front) reader_2d(rest_gap);
        translate([magnet_x, magnet_y, block_z - magnet[1] - magnet_fit[1]])
            cylinder(d = magnet[0] + magnet_fit[0], h = front);
        translate([0, axis[0], axis[1]]) rotate([0, 90, 0]) cylinder(d = pin_d + pin_fit[0], h = out_x + 1, $fn = 32);
    }
}

// Pressed from below, its tip pushes the power button of the reader
module power_arm()
{
    button = reader_bottom(power_x) + power_out + rest_gap;
    z = base_thickness + power_z;
    tip = z - arm_tip[1]/2;
    box([power_x - 5, block_x + 1], [bottom - arm[0], bottom], [0, arm[1]]);
    hull()
    {
        box([power_x - 4, power_x + 4], [button + arm_gap + tip, bottom - arm[0]/2], [0, arm[1]]);
        box([power_x - arm_tip[0]/2, power_x + arm_tip[0]/2], [button + arm_gap, button + arm_gap + 1], [tip, tip + arm_tip[1]]);
    }
    hull()
    {
        box([power_x - 5, power_x + 5], [bottom - arm[0]/2, bottom], [0, arm[1]]);
        box([power_x - 3.5, power_x + 3.5], [bottom, bottom + arm_out], [0, arm[1] - 1]);
    }
}

// The legs end before the lower edge of the case, so they are not seen
module cable_tie()
{
    x0 = plug_room/2;
    x1 = x0 + tie_leg[0];
    end = bottom - 1.2;
    module leg() polygon([[x0, reader[1] - 5], [x1 + 4, reader[1] - 5], [x1 + 4, reader[1] - 1.5], [x1, reader[1] + 2.5],
                          [x1, end - 1], [x1 - 1, end], [x0 + 1, end], [x0, end - 1]]);
    translate([usb_x, 0, 0]) both_sides() difference()
    {
        union()
        {
            linear_extrude(base_thickness) leg();
            // Thicker under the reader
            linear_extrude(tie_leg[1]) intersection()
            {
                leg();
                translate([0, reader[1] + 1]) square(50);
            }
        }
        // Notches: the tie does not slide, and does not touch the wall
        translate([x1 - tie_notch[0], tie_y - tie_width/2, -1]) cube([5, tie_width, 10]);
        translate([0, tie_y - tie_width/2, -1]) cube([50, tie_width, 1 + tie_notch[1]]);
    }
}

module base()
{
    linear_extrude(base_thickness) plate_2d();
    both_sides() base_rail();
    both_sides() chin_side();
    power_arm();
    cable_tie();
}

/** Frame **/

module window(y1)
{
    module hole(grow) translate([-sunken_x - grow, sunken_y[0] - grow]) square([2*(sunken_x + grow), y1]);
    translate([0, 0, -1]) linear_extrude(front + 2) hole(0);
    hull()
    {
        translate([0, 0, front - window_chamfer]) linear_extrude(0.001) hole(0);
        translate([0, 0, front + epsilon]) linear_extrude(0.001) hole(window_chamfer + epsilon);
    }
}

module frame()
{
    difference()
    {
        intersection()
        {
            outer();
            box([-out_x - 1, out_x + 1], [out_top - 1, split], [-1, front + 1]);
        }
        // Reader
        box([-in_x, in_x], [in_top, split + 1], [-1, lip_z]);
        window(split);
        both_sides()
        {
            frame_groove();
            tongue(0.2);
        }
    }
}

/** Lid **/

module lid()
{
    top = split + seam;
    r = hinge_r*tan(22.5);
    h = hinge_r;
    difference()
    {
        union()
        {
            along_x(-lid_x, lid_x)
            {
                // Plate, with a thicker edge next to the screen
                polygon([[top, front - 2.7], [top, front - window_chamfer], [top + window_chamfer, front], [axis[0], front],
                         [axis[0], front - lid_thickness], [top + 6.7 - lid_thickness, front - lid_thickness], [top + 4, front - 2.7]]);
                // Hinge
                translate(axis) polygon([[-h, r], [-h, -r], [-r, -h], [r, -h], [h, -r], [h, r], [r, h], [-h, h]]);
            }
            both_sides()
            {
                // Rests on the border of the reader, at the sides of the buttons
                box([sunken_x + 1.5, lid_x], [top + window_chamfer, reader_bottom(plate_x) - 0.5], [lip_z, front - epsilon]);
                translate([magnet_x, magnet_y, pad_z]) cylinder(r = pad_r, h = front - pad_z - epsilon);
            }
        }
        both_sides()
        {
            translate([magnet_x, magnet_y, pad_z - 1]) cylinder(d = magnet[0] + magnet_fit[0], h = 1 + magnet[1] + magnet_fit[1]);
            translate([lid_x - pin_depth, axis[0], axis[1]]) rotate([0, 90, 0]) cylinder(d = pin_d + pin_fit[1], h = pin_depth + 1, $fn = 32);
        }
        along_x(-grip[0]/2, grip[0]/2) polygon([[top - 1, front - 3], [top + grip[2], front - 3], [top + grip[2], front - 2.7],
                                                [top, front - 2.7 + grip[1]], [top - 1, front - 2.7 + grip[1]]]);
    }
}

module turned_lid(angle) translate([0, axis[0], axis[1]]) rotate([-angle, 0, 0]) translate([0, -axis[0], -axis[1]]) lid();

/** Only to draw and to check **/

// Rough model of the reader. The back profile is a bit fuller than in the photos. solid: without the
// details of the front, for the checks
module reader_model(solid = false)
{
    color("DimGray") difference()
    {
        union()
        {
            for (s = [[0, 10, 0.5], [0.5, 7, 0.7], [1.2, 4.5, 0.8], [2, 2.5, 1.2], [3.2, 1, 1.2], [4.4, 0, reader[2] - 4.4]])
                translate([0, 0, s[0]]) linear_extrude(s[2] + (s[0] < 4 ? 0.01 : 0)) offset(delta = -s[1]) reader_2d();
            linear_extrude(4.5) intersection()
            {
                reader_2d();
                translate([-28, 100]) square([62, 100]);
            }
        }
        if (!solid)
        {
            box([-sunken_x, sunken_x], sunken_y, [reader[2] - 1, reader[2] + 1]);
            translate([usb_x, 0, ports_z]) box([-3.9, 3.9], [165, 180], [-1.2, 1.2]);
            translate([9, 180, ports_z + 0.4]) rotate([90, 0, 0]) cylinder(d = 5.5, h = 15);
        }
    }
    if (!solid)
    {
        color("Gainsboro") box([-45.3, 45.3], [16.7, 139.1], [reader[2] - 2, reader[2] - 0.9]);
        color("DarkGray") box([-sunken_x, sunken_x], [split, buttons_y[0]], [reader[2] - 1, reader[2] + 0.2]);
        color("Silver") for (i = [-2:2]) translate([i*18.8, 0, 0]) box([-9.1, 9.1], buttons_y, [reader[2] - 1, reader[2] + 0.8]);
    }
    color("Silver") translate([power_x, 0, power_z]) box([-4.25, 4.25], [165, reader_bottom(power_x) + power_out], [-1.4, 1.4]);
}

// Straight plug, with the biggest usual size
module plug(size = [11, 8])
{
    color([0.2, 0.2, 0.2]) translate([usb_x, reader_bottom(usb_x) + 1, ports_z]) rotate([-90, 0, 0])
    {
        linear_extrude(24) offset(r = 2) square([size[0] - 4, size[1] - 4], center = true);
        cylinder(d = 3.6, h = 60);
    }
}

module placed_reader(solid = false) translate([0, rest_gap, base_thickness]) reader_model(solid);
module placed_plug() translate([0, rest_gap, base_thickness]) plug();

module case(angle = 0, up = 0)
{
    color("SteelBlue") base();
    translate([0, 0, up]) placed_reader();
    if (up == 0) placed_plug();
    color("LightSkyBlue") translate([0, 0, 2.4*up]) frame();
    color("SandyBrown") turned_lid(angle);
}

module template()
{
    linear_extrude(0.6) difference()
    {
        reader_2d();
        translate([-sunken_x, sunken_y[0]]) square([2*sunken_x, sunken_y[1] - sunken_y[0]]);
        translate([-sunken_x, buttons_y[0]]) square([2*sunken_x, buttons_y[1] - buttons_y[0]]);
        for (p = [[usb_x, 8], [power_x, 9]]) translate([p[0] - p[1]/2, reader_bottom(p[0]) - 4]) square([p[1], 10]);
    }
    // Gauge for the thickness: the edge of the reader has to go into the mouth
    translate([-14, 40, 0]) linear_extrude(2) difference()
    {
        square([28, reader[2] + front_gap + 8]);
        translate([8, 4]) square([30, reader[2] + front_gap]);
    }
}

if (part == "assembly") real() case();
else if (part == "open") real() case(open_angle);
else if (part == "exploded") real() case(open_angle, 30);
else if (part == "section") difference()
{
    real() case();
    translate([usb_x, -500, -500]) cube(1000);
}
else if (part == "base") real() base();
else if (part == "frame") translate([0, 0, front]) rotate([0, 180, 0]) real() frame();
else if (part == "lid") translate([0, bottom, front]) rotate([0, 180, 0]) real() lid();
else if (part == "template") real() template();
else if (part == "check") intersection()
{
    if (check == "base_reader" || check == "base_frame" || check == "base_plug") base();
    else if (check == "frame_reader") translate([0, -lift, 0]) frame();
    else turned_lid(open_angle);
    if (check == "base_frame") translate([0, -lift, 0]) frame();
    else if (check == "lid_base") base();
    else if (check == "lid_frame") frame();
    else if (check == "lid_plug" || check == "base_plug") placed_plug();
    else placed_reader(true);
}
