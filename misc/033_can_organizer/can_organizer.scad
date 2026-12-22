// Parametric, stackable, gravity fed can organizer.
// Cans lie on their side and roll to the front over a tilted floor. Walls, floor
// and back are lattices: cans only touch the floor with their rims, so only
// the edges of the floor need to be solid.
//
// Only the floor is tilted: modules are flat at the top and at the bottom, so all the ones of
// a can type are the same. The can at the back uses the gap that the tilted floor of the next
// level leaves. Each can type has its own width, but heights can be matched, so that stacks of
// different cans placed side by side end at the same height.
//
// Print it standing on its back (part = "print"), no supports needed.

/** [Can Info] **/
// Biggest can that fits in each type: standard_400g 75x112, medium 75x80 (75x77 cans and
// 67x80 glass jars), flat 86x55, small 67x42, large 86x85 (85x85 cans, as deep as flat so
// that both stacks line up)
can_type = "standard_400g"; // [standard_400g, medium, flat, small, large, custom]
// Measure the can over the rims (widest diameter)
custom_diam = 75;
custom_height = 112;
// Shortest can that will be used in the same module
custom_shortest = 112;

/** [Organizer Info] **/
// Depth of the shelf, including the part of the can that sticks out
shelf_depth = 280;
// Outer width. 0 for the one of the can type. Modules need the same width to be stacked
outer_width = 0;
// Minimum outer depth, so that all stacks are aligned
outer_depth = 219;
// Height of the module compared to the one of the 400g cans: [4, 5] makes 4 levels of this
// module as high as 5 levels of 400g cans. [1, 0] for the minimum height that the can needs,
// [0, 0] for the one of the can type
height_ratio = [0, 0];
// Cans stored one behind the other. 0 for as many as fit in shelf and printer
cans_deep = 0;
// Columns side by side, sharing walls
lanes = 1;
// Floor tilt in degrees
slope = 5;

/** [Lid] **/
// Thickness of the lid that closes the stack and works as a shelf
lid_thickness = 1.2;
// Solid lid, or lattice to save plastic
lid_solid = true;

/** [Thickness and lattice] **/
// 1.7 are 4 perimeters with a 0.4 nozzle
wall = 1.7;
// Solid border of each lattice
border = 6;
// Width of the lattice ribs
rib = 5;
// Approximate size of the lattice cells
cell = 38;
// Radius of the corners of the lattice, reinforces the joints between ribs
rounding = 2.5;
// Radius of the outer corners
corner_rounding = 4;

/** [Other] **/
part = "print"; // [print, lid, module, assembly]
// Levels shown in assembly
levels = 3;
// Extra width of the lane, so that cans roll freely
can_clearance = 2.5;
// Height of the front stop
lip_height = 10;
tolerance = 0.4;
// Max height of the printer
max_print_height = 250;

// Small cuantity to ensure cutting though
epsilon = 0.1;
$fn = 100;
// Segments of the rounded corners. There are a lot of them, rendering gets slow if increased
corner_fn = 12;

// [biggest diameter, tallest can, shortest can, outer width (0 to fit the can), height ratio]
can = can_type == "standard_400g" ? [75, 112, 112, 126.5, [1, 1]]
    : can_type == "medium"        ? [75, 80, 70, 0, [1, 1]]
    : can_type == "flat"          ? [86, 55, 42, 0, [4, 5]]
    : can_type == "small"         ? [67, 42, 39, 0, [1, 0]]
    : can_type == "large"         ? [86, 85, 85, 0, [4, 5]]
    : [custom_diam, custom_height, custom_shortest, 0, [1, 0]];

can_d = can[0];
can_r = can_d/2;
can_h = can[1];

tan_s = tan(slope);

min_width = lanes*(can_h + can_clearance) + (lanes+1)*wall;
width = max(min_width, outer_width > 0 ? outer_width : lanes == 1 ? can[3] : 0);
lane_width = (width - (lanes+1)*wall)/lanes;
// If the spare width is enough for the cans to turn and jam, it is filled with a rib on
// each side of the lane
spare = (width - min_width)/lanes;
side_rib = spare > 4 ? spare/2 : 0;
// Solid part of the floor on each side of the lane, for the rims of the can. The shortest can
// may be anywhere in the lane, its rims should never get to the holes
rail = max(2*border, lane_width - side_rib - can[2] + 2);

// The floor bends up 45 degrees at the front (before tilting it). A can resting there
// touches both planes, so its center is r*tan(bend/2) behind the bend, along the floor.
bend_angle = slope + atan(1 - tan_s);
rest_dist = can_r*tan(bend_angle/2);
function bend_pos(n) = wall + (n-1)*can_d*cos(slope) + can_r + rest_dist*cos(slope) + 2;
function module_depth(n) = bend_pos(n) + lip_height + wall;
// Part of the can that sticks out when resting against the stop
stick_out = can_r - lip_height - wall - rest_dist*cos(slope) + can_r*sin(slope);
function total_depth(n) = max(module_depth(n), outer_depth) + max(0, stick_out);

fitting = [for (n = [1:20]) if (total_depth(n) <= shelf_depth && module_depth(n) <= max_print_height) n];
n_deep = cans_deep > 0 ? cans_deep : max(concat([1], fitting));
depth = max(module_depth(n_deep), outer_depth);
bend_y = depth - lip_height - wall;
first_can_y = depth + stick_out - can_r;

// Front of the side walls is cut back to grab the can
grip = can_r*0.6;
top_y = depth - grip;

// Joint between levels: a lock and two pads on top of each wall, near the front, hold the
// wall of the next level. At the back, the wall is held between a tab of the back panel and a
// guide on the outer side. There are no teeth there, so it fits with any bottom edge.
// Fixed distance to the back, so that modules of different depth fit together
lock_y = min(160, depth - 52);
lock_height = 3;
// Vertical part of the lock: without it modules would climb over the 45 degree sides
lock_step = 1.2;
lock_length = 16;
pad = 1.8;
pad_length = lock_length + 8;
pad_height = 5;
// Has to fit under the lid
tab_height = 4.5;
guide_length = 24;
joint_gap = tolerance*0.75;

// Height of the module. Cans have to be lifted over the lip to get out, and have to
// roll under the inner pads
min_pitch = wall + can_d/cos(slope)
          + max(lip_height + 2, pad_height + 0.5 + tan_s*(depth - lock_y + pad_length/2));
// Based on the height of the 400g modules, so that stacks of different cans match
base_pitch = wall + 75/cos(slope) + lip_height + 2;
ratio = height_ratio[0] > 0 ? height_ratio : can[4];
pitch = ratio[1] > 0 ? base_pitch*ratio[1]/ratio[0] : min_pitch;

// The can at the back is higher than the walls, the lid has to be above it
lid_gap = max(lock_height + 2, wall + can_d/cos(slope) + tan_s*(depth - can_r - wall) - pitch + 0.8);

echo(str("Can: ", can_d, "x", can_h, "  Lanes x deep: ", lanes, " x ", n_deep,
         "  Outer size (w x d): ", width, " x ", depth, "  Depth with cans: ", total_depth(n_deep),
         "  Height: ", pitch));
assert(pitch >= min_pitch - 0.01,
       str("Can does not fit in this height, it needs at least ", min_pitch/base_pitch, " times the 400g one. Change height_ratio"));
assert(depth <= max_print_height, "Too deep to be printed standing, reduce cans_deep");
assert(total_depth(n_deep) <= shelf_depth, "Does not fit in the shelf, reduce cans_deep");

// Moves the un-tilted model to its tilted position. Back stays vertical
module tilt()
{
    multmatrix([[1,0,0,0], [0,1,0,0], [0,-tan_s,1,tan_s*depth], [0,0,0,1]])
    children();
}

// 2D pattern of rhombus for a size_x * size_y panel. Y is the printing direction:
// cells are cut by all edges but the last one, that would be left as a bridge
module lattice_holes(size_x, size_y, cell = cell, radius = rounding)
{
    sx = size_x - 2*border;
    sy = size_y - 2*border;
    nx = max(1, round(sx/cell));
    cx = sx/nx;
    ny = max(1, floor(sy/cx*2)/2);
    cy = sy/ny;

    translate([border, border])
    round_2d(radius)
    intersection()
    {
        square([sx, sy]);
        for (j = [-1:2*ny-1], i = [0:nx])
        {
            x = (i + (j%2 == 0 ? 0.5 : 0))*cx;
            y = (j+1)*cy/2;
            if (y + cy/2 <= sy + epsilon)
            translate([x, y])
            offset(delta = -rib/2)
            polygon([[-cx/2, 0], [0, -cy/2], [cx/2, 0], [0, cy/2]]);
        }
    }
}

// 2D pattern of slots for narrow panels, where the ribs of the rhombus would fill everything.
// Y is the printing direction: both ends are at 45 degrees, without sharp tips between slots
module slot_holes(size_x, size_y)
{
    tip = size_x/2;
    n = max(1, round((size_y - 2*border - tip + rib)/(cell + rib)));
    step = (size_y - 2*border - tip + rib)/n;
    length = step - rib*sqrt(2);
    round_2d(rounding)
    for (i = [0:n-1])
    translate([0, border + i*step])
    polygon([[0, 0], [tip-rib/2, tip-rib/2], [tip+rib/2, tip-rib/2], [size_x, 0],
             [size_x, length], [tip, length + tip], [0, length]]);
}

// Rounds convex corners of a 2D shape. Parts narrower than 2*radius disappear
module round_2d(radius)
{
    offset(r = radius, $fn = corner_fn) offset(delta = -radius) children();
}

// Lock between levels: a small step and then 45 degrees, to be printable
module lock_2d(tol = 0)
{
    l = lock_length/2;
    slope_l = lock_height - lock_step;
    offset(delta = tol)
    polygon([[-l, -epsilon], [l, -epsilon], [l, lock_step], [l-slope_l, lock_height],
             [-l+slope_l, lock_height], [-l, lock_step]]);
}

// Outline of a wall, all corners rounded but the ones on the printing bed
module wall_outline(bottom)
{
    module sharp() polygon([[0, bottom], [depth, 0], [depth, wall+lip_height],
                            [top_y, wall+lip_height+grip], [top_y, pitch], [0, pitch]]);
    round_2d(corner_rounding)
    offset(r = -corner_rounding, $fn = corner_fn) offset(delta = corner_rounding) sharp();
    intersection()
    {
        sharp();
        square([depth/4, pitch]);
    }
}

// Side view of a wall: X is depth, Y is height
module wall_2d(outer)
{
    floor_back = tan_s*depth;
    difference()
    {
        union()
        {
            // Inner walls start at the floor, cans of the level below may be under it
            wall_outline(outer ? 0 : floor_back);
            if (outer) translate([lock_y, pitch]) lock_2d();
        }

        // Lattice follows the floor
        round_2d(rounding)
        intersection()
        {
            multmatrix([[1,0,0,0], [-tan_s,1,0,floor_back], [0,0,1,0], [0,0,0,1]])
            // Lattice is defined with the printing direction in Y
            // and rounded once it is cut
            mirror([1,-1]) lattice_holes(pitch, top_y, radius = 0);
            square([top_y, pitch - border]);
        }

        // Solid under the floor: with a hole there, the bottom edge is printed as a tall and
        // thin column that shakes
        if (outer) translate([lock_y, 0]) lock_2d(tolerance);
    }
}

module side_wall(outer)
{
    // Sketch XY -> YZ
    multmatrix([[0,0,1,0], [1,0,0,0], [0,1,0,0], [0,0,0,1]])
    linear_extrude(height = wall)
    wall_2d(outer);
}

module floor_panel()
{
    linear_extrude(height = wall)
    difference()
    {
        square([width, bend_y + wall]);
        for (i = [0:lanes-1])
        translate([wall + i*(lane_width+wall) + rail, 0])
        // Between the solid rails for the rims of the can
        if (lane_width - 2*rail > cell)
            translate([-border, 0]) lattice_holes(lane_width - 2*rail + 2*border, bend_y);
        else if (lane_width - 2*rail > 2*rounding)
            slot_holes(lane_width - 2*rail, bend_y);
    }

    // Front stop, with a gap for the finger in wide lanes. With several lanes it also
    // holds the inner walls, so it can not be cut
    gap = lanes == 1 && lane_width > 60 ? lane_width*0.35 : 0;
    difference()
    {
        multmatrix([[0,0,1,0], [1,0,0,0], [0,1,0,0], [0,0,0,1]])
        linear_extrude(height = width)
        round_2d(0.7)
        polygon([[bend_y-wall, 0], [bend_y+wall*0.4, 0], [depth, lip_height+wall*0.6],
                 [depth, lip_height+wall], [depth-wall, lip_height+wall], [bend_y, wall], [bend_y-wall, wall]]);

        if (gap > 0)
        for (i = [0:lanes-1])
        translate([wall + i*(lane_width+wall) + lane_width/2 - gap/2, bend_y + wall, -epsilon])
        cube([gap, depth, lip_height*2]);
    }
}

module back_panel()
{
    // From the floor to the top, the last part fits between the walls of the next level
    bottom = tan_s*depth - border/2;
    height = pitch - bottom;
    multmatrix([[1,0,0,0], [0,0,1,0], [0,1,0,bottom], [0,0,0,1]])
    linear_extrude(height = wall)
    {
        difference()
        {
            square([width, height]);
            for (i = [0:lanes-1])
            translate([wall + i*(lane_width+wall), 0])
            lattice_holes(lane_width, height);
        }
        tab_x = wall + joint_gap;
        tab_z = height + tab_height;
        polygon([[tab_x, height - border/2], [width - tab_x, height - border/2], [width - tab_x, tab_z - 1],
                 [width - tab_x - 1, tab_z], [tab_x + 1, tab_z], [tab_x, tab_z - 1]]);
    }
}

// Ribs along the walls, at the height of the center of the can. The wall is solid behind them:
// over the holes of the lattice they would be printed as thin columns that shake
module side_ribs()
{
    for (i = [0:lanes-1], right = [0, 1])
    translate([wall + i*(lane_width+wall) + right*lane_width, 0, wall + can_r])
    mirror([right, 0, 0])
    {
        translate([-epsilon, 0, 0]) cube([side_rib + epsilon, top_y, wall]);
        translate([-wall, 0, (wall - border)/2]) cube([wall, top_y, border]);
    }
}

// Pad growing towards -X from a wall, with its origin at the top of it. All sides at 45 degrees
module joint_pad()
{
    l = pad_length/2;
    difference()
    {
        hull() for (p = [[0, l], [-pad, l - pad]])
        translate([p[0], 0, 0])
        multmatrix([[0,0,1,0], [1,0,0,0], [0,1,0,0], [0,0,0,1]])
        linear_extrude(height = 0.01)
        polygon([[-p[1], -pad_height], [p[1], -pad_height], [p[1], 0],
                 [p[1]-lock_height, lock_height], [-p[1]+lock_height, lock_height], [-p[1], 0]]);

        // Room for the wall of the next level
        translate([-joint_gap, -2*l, 0])
        cube([1, 4*l, 2*lock_height]);
    }
}

module joint_pads()
{
    for (x = [0, width - wall]) translate([x, lock_y, pitch])
    {
        joint_pad();
        translate([wall, 0, 0]) mirror([1,0,0]) joint_pad();
    }
}

// Thicker top and front edges of the outer walls, as thick as the joint pads so that modules
// do not get wider. The top one is the free side while printing: without it walls shake, and
// the joints with them. The front one works as a column: it is where walls bend first under
// the weight of the levels above
module edge_ribs()
{
    module rib_2d(x) polygon([[epsilon, x-border-pad], [0, x-border-pad], [-pad, x-border], [-pad, x], [epsilon, x]]);
    module ribs() intersection()
    {
        union()
        {
            translate([-pad, 0, pitch - border]) cube([pad + epsilon, top_y, border]);
            linear_extrude(height = pitch) rib_2d(top_y);
        }
        multmatrix([[0,0,1,-2*pad], [1,0,0,0], [0,1,0,0], [0,0,0,1]])
        linear_extrude(height = 4*pad) wall_outline(0);
    }
    ribs();
    translate([width, 0, 0]) mirror([1, 0, 0]) ribs();
}

// Guides at the back, on the outer side of the wall of the next level. They start on the bed
module back_guides()
{
    module guide() translate([0, guide_length, pitch]) rotate([90, 0, 0])
    linear_extrude(height = guide_length)
    polygon([[-pad, -border/2], [-joint_gap, -border/2], [-joint_gap, lock_height - 1],
             [-joint_gap - 0.8, lock_height], [-pad, lock_height]]);
    guide();
    translate([width, 0, 0]) mirror([1, 0, 0]) guide();
}

module can_organizer()
{
    for (i = [0:lanes])
    translate([i*(lane_width+wall), 0, 0])
    side_wall(outer = i == 0 || i == lanes);

    back_panel();
    edge_ribs();
    back_guides();
    joint_pads();
    tilt()
    {
        floor_panel();
        if (side_rib > 0) side_ribs();
    }
}

// Shelf for the top of the stack. Its sides fit in the joints as the walls of a module
module lid()
{
    intersection()
    {
        sharp_lid();
        linear_extrude(height = 2*(lid_gap + lid_thickness))
        round_2d(corner_rounding) square([width, top_y]);
    }
}

module sharp_lid()
{
    for (x = [0, width - wall])
    multmatrix([[0,0,1,x], [1,0,0,0], [0,1,0,0], [0,0,0,1]])
    linear_extrude(height = wall)
    difference()
    {
        square([top_y, lid_gap + epsilon]);
        translate([lock_y, 0]) lock_2d(tolerance);
    }

    translate([0, 0, lid_gap])
    linear_extrude(height = lid_thickness)
    difference()
    {
        square([width, top_y]);
        if (!lid_solid) lattice_holes(width, top_y, 22);
    }

    // Cross ribs, only where cans do not get over the walls and out of the joint pads
    free_y = depth - (pitch - wall - can_d/cos(slope))/tan_s;
    for (y = [8, lock_y-70, lock_y-43, lock_y-17, lock_y+15, top_y-wall])
    if (y == 8 || y > free_y)
    translate([wall - epsilon, y, 1])
    cube([width - 2*wall + 2*epsilon, wall, lid_gap - 1 + epsilon]);
}

// Cans in their resting position. lift moves the first one over the front stop
module cans(lift = false)
{
    for (i = [0:lanes-1], j = [0:n_deep-1])
    {
        // Center of the first can, measured along the tilted floor
        y = first_can_y - j*can_d*cos(slope);
        floor_z = wall + tan_s*(depth - (y - can_r*sin(slope)));
        lifted = lift && j == 0;
        translate([wall + i*(lane_width+wall) + (lane_width - can_h)/2,
                   lifted ? depth - wall/2 : y,
                   lifted ? wall + lip_height + can_r + 0.5 : floor_z + can_r*cos(slope)])
        rotate([0, 90, 0]) cylinder(d = can_d, h = can_h);
    }
}

if (part == "print") rotate([90, 0, 0]) can_organizer();
else if (part == "lid") rotate([180, 0, 0]) lid();
else if (part == "module") can_organizer();
else if (part == "assembly")
{
    for (l = [0:levels-1]) translate([0, 0, l*pitch])
    {
        color("SteelBlue") can_organizer();
        color("Silver") cans();
    }
    color("SandyBrown") translate([0, 0, levels*pitch]) lid();
}
