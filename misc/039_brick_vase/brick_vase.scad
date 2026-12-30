// Vase for LEGO flowers shaped as a big 1x1 round brick, and a wall bracket to hang it.
//
// The bracket is a big 1x1 L bracket with one stud. The vase has under it the same hole as the
// real brick, so it is placed on the stud. It also stands on a table without the bracket.
//
// The back of the bracket is set with mount: pockets for magnets, to use it on a metal surface, a
// recess for a removable adhesive strip, both, or flat.
//
// Print both parts as exported. The vase needs supports in the hole under it and under the step
// of the foot, both flat as in the real brick.
//
// Axes: Z up. The vase is centered on the origin. In the bracket, the stud is centered on the
// origin and the wall is at the back, Y+.

/** [Size] **/
// How many times bigger than the real brick
scale_factor = 9;

/** [Vase] **/
// Minimum thickness of the walls
wall = 2.4;
// Diameter of the opening for the stems
opening_d = 30;
// Chamfer under the step of the foot. The real brick has none. With 6.3 the step is a cone that needs
// no supports
step_chamfer = 0;

/** [Bracket] **/
// Vases side by side
studs = 1; // [1:3]
// Thickness of the plate at the wall and of the one with the stud
back_thickness = 8;
base_thickness = 8;
// Gap around the stud, on each side
stud_clearance = 0.3;
// Gap over the stud: room for a roof that sags a bit, or for remains of the supports
stud_top_gap = 1.2;

/** [Mount] **/
// How the bracket is fixed
mount = "magnets"; // [magnets, strip, both, flat]
// Diameter and height of the magnets
magnet_size = [7.8, 2.75];
// Added to the diameter and to the depth of the pockets. Horizontal holes print narrower
magnet_fit = [0.4, 0.1];
// From the center of the magnets to the edges of the back
magnet_margin = 10;
// Width of the recess for the strip. It is open at the bottom, for the tab that removes it
strip_width = 20;
// Depth of the recess. It has to be less than the thickness of the strip, or it will not touch the wall
strip_depth = 0.4;
// From the end of the recess to the top of the bracket
strip_margin = 8;

/** [Other] **/
part = "assembly"; // [assembly, exploded, back, section, vase, bracket]
// Rounding of the visible edges
edge = 1.2;
// Chamfer of the edges on the bed
bed_chamfer = 0.6;
// Small quantity to ensure cutting through
epsilon = 0.1;
$fn = 120;

/** Measures of the real brick, scaled. From the LDraw part 3062b, but the body is 0.2 narrower **/
pitch = 8*scale_factor;
body_d = 7.8*scale_factor;
body_h = 9.6*scale_factor;
stud_d = 4.8*scale_factor;
stud_h = 1.6*scale_factor;
// Narrow part at the bottom
foot_d = 6.4*scale_factor;
foot_h = 2*scale_factor;

socket_r = stud_d/2 + stud_clearance;
socket_h = stud_h + stud_top_gap;
floor_z = max(socket_h, foot_h) + wall;
inner_r = body_d/2 - wall;
// The corner of the floor follows the chamfer of the step, to keep the wall there
floor_r = min(inner_r, floor_z + body_d/2 - step_chamfer - foot_h - wall*sqrt(2));
opening_r = opening_d/2;
// The inside narrows at 45 degrees up to the opening
cone_z = body_h - (inner_r - opening_r);

back_h = body_h;
bracket_w = studs*pitch;
// Center of each stud. Magnets and strips are repeated for each one
stud_x = [for (i = [0:studs-1]) (i - (studs-1)/2)*pitch];
magnets = mount == "magnets" || mount == "both";
strip = mount == "strip" || mount == "both";

assert(opening_r <= stud_d/2 - wall, "The opening is too wide for the neck");
assert(foot_d/2 - socket_r >= wall, "The wall around the socket is too thin");
assert(step_chamfer <= (body_d - foot_d)/2 + epsilon, "The chamfer is bigger than the step");
assert(cone_z > floor_z, "There is no room inside the vase");
assert(mount != "both" || pitch/2 - magnet_margin - magnet_size[0]/2 >= strip_width/2 + 1, "The magnets are over the strip");
assert(!magnets || magnet_size[1] + magnet_fit[1] <= back_thickness - 1.6, "The back is too thin for the magnets");

echo(str("Vase: ", body_d, " x ", body_h + stud_h, " mm, ", body_h + stud_h - floor_z, " mm deep"));

// Rounds the convex corners
module round_2d(r) offset(r = r) offset(delta = -r) children();

module vase_outer_2d()
{
    foot_r = foot_d/2;
    body_r = body_d/2;
    intersection()
    {
        // Mirrored and going below the bed, so that only the visible edges are rounded
        round_2d(edge) for (m = [0, 1]) mirror([m, 0])
            polygon([[-epsilon, -10], [foot_r, -10], [foot_r, foot_h], [body_r - step_chamfer, foot_h], [body_r, foot_h + step_chamfer],
                     [body_r, body_h], [stud_d/2, body_h], [stud_d/2, body_h + stud_h], [-epsilon, body_h + stud_h]]);
        polygon([[0, 0], [foot_r - bed_chamfer, 0], [foot_r, bed_chamfer], [body_r + 1, bed_chamfer],
                 [body_r + 1, body_h + stud_h + 1], [0, body_h + stud_h + 1]]);
    }
}

module vase()
{
    top = body_h + stud_h;
    rotate_extrude() difference()
    {
        vase_outer_2d();
        // Socket for the stud, with a chamfer at the entry
        polygon([[-1, -1], [socket_r + bed_chamfer + 1, -1], [socket_r, bed_chamfer], [socket_r, socket_h],
                 [-1, socket_h]]);
        // Room for the stems
        polygon([[-1, floor_z], [floor_r, floor_z], [inner_r, floor_z + inner_r - floor_r], [inner_r, cone_z], [opening_r, body_h],
                 [opening_r, top - edge], [opening_r + edge + 1, top + 1], [-1, top + 1]]);
    }
}

// Plate with the bottom edge chamfered. Outline has to be convex
module bed_plate(h)
{
    hull()
    {
        linear_extrude(epsilon) offset(delta = -bed_chamfer) children();
        translate([0, 0, bed_chamfer]) linear_extrude(h - bed_chamfer) children();
    }
}

// The stud on top of the base, at z = 0
module bracket()
{
    wall_y = pitch/2 + back_thickness;
    corner = pitch/10;
    // Fillet between both plates, it fits in the room around the foot of the vase
    fillet = min(4, (pitch - foot_d)/2 - 1);
    difference()
    {
        union()
        {
            // Base
            translate([0, 0, -base_thickness]) bed_plate(base_thickness)
                translate([-bracket_w/2, -pitch/2]) hull()
                {
                    translate([edge, edge]) circle(edge);
                    translate([bracket_w - edge, edge]) circle(edge);
                    translate([0, pitch/2]) square([bracket_w, pitch/2 + back_thickness]);
                }
            // Stud
            for (sx = stud_x) translate([sx, 0, -epsilon]) rotate_extrude() intersection()
            {
                round_2d(edge) translate([-stud_d/2, -10]) square([stud_d, stud_h + 10 + epsilon]);
                square([stud_d, stud_h + 1]);
            }
            // Back, with the top corners rounded
            translate([0, wall_y, 0]) rotate([90, 0, 0]) linear_extrude(back_thickness) hull()
            {
                translate([-bracket_w/2, -epsilon]) square([bracket_w, 1]);
                for (x = [-1, 1]) translate([x*(bracket_w/2 - corner), back_h - corner]) circle(corner);
            }
            translate([-bracket_w/2, 0, 0]) rotate([90, 0, 90]) linear_extrude(bracket_w)
                polygon([[pitch/2 - fillet, 0], [pitch/2 - fillet, -epsilon], [pitch/2 + epsilon, -epsilon],
                         [pitch/2 + epsilon, fillet], [pitch/2, fillet]]);
        }
        if (magnets)
            for (sx = stud_x, x = [-1, 1], z = [magnet_margin - base_thickness, back_h - magnet_margin])
                translate([sx + x*(pitch/2 - magnet_margin), wall_y + epsilon, z]) rotate([90, 0, 0])
                    cylinder(d = magnet_size[0] + magnet_fit[0], h = magnet_size[1] + magnet_fit[1] + epsilon);
        if (strip)
            for (sx = stud_x) translate([sx - strip_width/2, wall_y - strip_depth, -base_thickness - epsilon])
                cube([strip_width, strip_depth + epsilon, back_h + base_thickness - strip_margin + epsilon]);
    }
}

module both(gap = 0)
{
    color("Gold") for (sx = stud_x) translate([sx, 0, gap]) vase();
    color("Goldenrod") bracket();
}

if (part == "assembly") both();
else if (part == "exploded") both(35);
else if (part == "back") rotate([0, 0, 180]) both();
else if (part == "section") difference()
{
    both();
    translate([0, -500, -500]) cube(1000);
}
else if (part == "vase") vase();
else if (part == "bracket") translate([0, 0, base_thickness]) bracket();
