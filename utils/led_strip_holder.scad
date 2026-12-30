// Holder for a LED strip inside a lamp, and the rail where it is fixed.
// It is a thin column with rounded ends. The strip goes up one side, around the top and down the other
// side, so it points to both sides and the column makes little shadow on the front and on the back.
//
// PRINT THE HOLDER IN PETG, NOT IN PLA: the strip is glued to it, and PLA gets soft at 55-60 C.
//
// Load it with use <>, the sizes that depend on each lamp are arguments.

led_column_thickness = 3;
// Diameter of both ends of the column, where the strip turns around. Strips with a silicone cover
// can not be bent more than this
led_tip_diam = 20;
// Length of the part that gets wider, before each end
led_tip_length = 30;
led_foot_height = 2;
led_foot_width = 36;
// Width of the legs that join the foot and the column
led_leg_width = 8;
// Space between the foot and the column, for the strip
led_window_height = 4;
led_hook = 1.4;
led_fit = 0.15;

// Height of the holder shared by all the lamps, so that the same printed part fits in any of them.
// Lower only if the lamp is not high enough
led_shared_height = 190;

function led_holder_height(max_height) = min(led_shared_height, max_height);
// Depth of the column. Twice the strip, so that it can be glued a bit tilted and its ends do not meet
function led_holder_depth(strip_width) = 2*strip_width + 0.5;
// How much the rail sticks out of the wall
function led_rail_height() = led_foot_height + 2*led_fit + led_hook;
function led_column_bottom() = led_foot_height + led_window_height + led_tip_diam/2;
// Length of strip that fits. It starts and ends next to the foot
function led_strip_length(height) = 2*(height - led_tip_diam/2 - led_column_bottom()) + PI*led_tip_diam/2;

// Printed flat, as it is. Centered in X, foot on Y = 0.
module led_strip_holder(height, strip_width = 10)
{
    depth = led_holder_depth(strip_width);
    bottom = led_column_bottom();
    top = height - led_tip_diam/2;
    half = led_column_thickness/2;

    linear_extrude(depth)
    {
        translate([-half, bottom - half]) square([led_column_thickness, top - bottom + 2*half]);
        // Both ends get wider little by little, so that the strip is not folded
        tip_2d([bottom, 1], led_tip_diam);
        tip_2d([top, -1], led_tip_diam);
        translate([-led_foot_width/2, 0]) square([led_foot_width, led_foot_height]);
        translate([-led_leg_width/2, 0]) square([led_leg_width, bottom]);
    }
}

// end: [height of its center, 1 if the column goes up from there or -1 if it goes down]
module tip_2d(end, diameter)
{
    hull()
    {
        translate([0, end[0]]) circle(d = diameter);
        translate([0, end[0] + end[1]*led_tip_length]) square([led_column_thickness, 1], center = true);
    }
}

// Rail for the foot of the holder, which slides into it along Z. The wall is on Y = 0 and the rail
// starts on Z = 0, the foot is kept at the height z_foot.
module led_holder_rail(z_foot, depth)
{
    half = led_foot_width/2 + led_fit;
    height = led_rail_height();
    overlap = 0.1;

    for (side = [0, 1]) mirror([side, 0, 0])
    {
        // Keeps the foot at its height
        translate([half - 8, -overlap, 0]) cube([8 + led_hook, height + overlap, z_foot]);
        linear_extrude(z_foot + depth + 2)
        {
            translate([half, -overlap]) square([led_hook, height + overlap]);
            translate([half - 3, height - led_hook]) square([3 + led_hook, led_hook]);
        }
        // Small bump that keeps the foot from sliding out
        translate([half + 0.15, -overlap, z_foot + depth + 0.7]) rotate([-90, 0, 0])
            cylinder(r = 0.5, h = height, $fn = 24);
    }
}
