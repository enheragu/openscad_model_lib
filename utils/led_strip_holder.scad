// Holder for a LED strip inside a lamp, and the rail where it is fixed.
// It is a thin column with rounded ends. The strip is wound around it, so it points to both sides
// and the column makes little shadow on the front and on the back.
//
// The strip is a bit tilted: in each lap it moves its own width, so that laps are side by side. That
// is why two laps need the width of three strips. Between laps, the strip goes through the window
// that there is under the column.
//
// PRINT THE HOLDER IN PETG, NOT IN PLA: the strip is glued to it, and PLA gets soft at 55-60 C.
//
// Load it with use <>, the sizes that depend on each lamp are arguments.

led_column_thickness = 3;
// Diameter of both ends of the column, where the strip turns around
led_tip_diam = 12;
// Length of the part that gets wider, before each end
led_tip_length = 18;
led_foot_height = 2;
led_foot_width = 36;
// Width of the legs that join the foot and the column
led_leg_width = 8;
// Space between the foot and the column, for the strip
led_window_height = 4;
led_hook = 1.4;
led_fit = 0.15;
// Gap between laps
led_lap_gap = 0.5;

function led_pitch(strip_width) = strip_width + led_lap_gap;
// Minimum depth of the column
function led_min_depth(strip_width, laps) = strip_width + laps*led_pitch(strip_width);
// How much the rail sticks out of the wall
function led_rail_height() = led_foot_height + 2*led_fit + led_hook;
function led_column_bottom() = led_foot_height + led_window_height + led_tip_diam/2;
// Length of strip that fits. It starts and ends next to the foot
function led_strip_length(height, laps) =
    2*laps*(height - led_tip_diam/2 - led_column_bottom()) + (2*laps - 1)*PI*led_tip_diam/2;

// Printed flat, as it is. Centered in X, foot on Y = 0.
// The foot can be shorter than the column (foot_depth), to leave space to other parts.
// If the column is deeper than what the strip needs, only its thin part gets to both sides. The round
// ends are as deep as the strip, so that they do not touch the front nor the back of the lamp.
module led_strip_holder(height, depth, foot_depth, strip_width = 10, laps = 2)
{
    pitch = led_pitch(strip_width);
    bottom = led_column_bottom();
    top = height - led_tip_diam/2;
    half = led_column_thickness/2;
    first_lap = (depth - led_min_depth(strip_width, laps))/2;
    // Up to the round end of the column
    window = led_window_height + 2;
    assert(first_lap >= 0, "The column is too narrow for that strip");

    linear_extrude(depth)
        translate([-half, bottom - half]) square([led_column_thickness, top - bottom + 2*half]);

    // Both ends get wider little by little, so that the strip is not folded
    slope = min(first_lap, led_tip_diam/2 - half);
    for (end = [[bottom, 1], [top, -1]]) hull()
    {
        // 45 degrees, to print it without supports
        translate([0, 0, first_lap - slope]) linear_extrude(0.01) tip_2d(end, led_tip_diam - 2*slope);
        translate([0, 0, first_lap]) linear_extrude(depth - 2*first_lap) tip_2d(end, led_tip_diam);
    }

    linear_extrude(foot_depth)
        translate([-led_foot_width/2, 0]) square([led_foot_width, led_foot_height]);

    difference()
    {
        linear_extrude(foot_depth) translate([-led_leg_width/2, 0]) square([led_leg_width, bottom]);
        // Windows for the strip, one between each two laps
        if (laps > 1) for (i = [1:laps-1])
            translate([-led_tip_diam, led_foot_height, first_lap + i*pitch - 1])
            rotate([90, 0, 90]) linear_extrude(2*led_tip_diam)
                // With a 45 degrees roof, to print it without supports
                polygon([[0, 0], [window, 0], [window, strip_width + 2],
                         [window/2, strip_width + 2 + window/2], [0, strip_width + 2]]);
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
