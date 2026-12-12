// Baskets for the inner side of a closet door, with the same look as the can organizer
// (033_can_organizer). Long boxes (sleeves of coffee capsules) stand at the back and small
// things go in front. A comb that can be taken out keeps the boxes upright, and a second one
// turned around holds another row in front. Without combs the basket is open.
//
// The door is wider than the printer, so the width is split in modules that are placed side by
// side. Each one is screwed or glued to the door by its back.
//
// Print it standing on its floor (part = "basket"), no supports needed. The comb is printed
// standing too (part = "comb").

/** [Boxes] **/
// Section of the box: width along the door x depth
box_size = [38, 38];
// Length of the box, standing. Only used to show it and to compute the free height
box_length = 280;
// Extra room for each box, in total (half of it at each side), so that it slides in and out easily
box_clearance = 1.3;

/** [Basket] **/
// Width of the door
door_width = 350;
// Free space on each side of the door. Check that the door closes with the baskets
side_margin = 5;
// Baskets side by side. Each one has to fit in the printer
modules = 2;
// Boxes side by side in each module. 0 for as many as fit in the door
lanes = 0;
// Depth of the part in front of the combs. 0 for another box
front_depth = 0;
// Height of the back and the sides
height = 75;
// Height of the front
front_height = 50;
// Height of the comb. Boxes have to be lifted this much to take them out
comb_height = 50;
// Bumps at the ends of the comb that click in the sides of the basket. 0 to remove them
click = 0.6;
// Chamfer at the bottom of the ends of the comb: guides it when it goes in, and makes room for
// the first layers, that are printed a bit wider
lead_in = 1;

/** [Fixing] **/
// Countersunk screws through the top of the back. 0 to glue it
screw_diam = 3.5;
screw_head = 7;
// Solid bands at the top and bottom of the back, for the screws or for double sided tape
band = 16;

/** [Thickness and lattice] **/
// 1.7 are 4 perimeters with a 0.4 nozzle
wall = 1.7;
// The back is thicker, for the head of the screws
back_wall = 3;
// Separators of the comb, between boxes. 1.2 are 3 perimeters: thinner than the walls, they are
// protected between the boxes and leave room at the sides of the door
fin = 1.2;
// Thicker top edge of the front and the sides, growing outwards: it is the part that gets the
// knocks. It counts in the width of the module
rim = 1.2;
// Solid border of each lattice
border = 6;
// Width of the lattice ribs
rib = 5;
// Approximate size of the lattice cells
cell = 38;
// Smaller cells in the floor, so that small things do not fall through
floor_cell = 22;
// Radius of the corners of the lattice, reinforces the joints between ribs
rounding = 2.5;
// Radius of the outer corners
corner_rounding = 4;

/** [Other] **/
part = "basket"; // [basket, comb, assembly]
// Gap between modules, only for the assembly and the total width
module_gap = 1;
// Height between the floors of the two levels shown in assembly
level_gap = 180;
tolerance = 0.4;
// Max width of the printer
max_print_width = 250;

// Small cuantity to ensure cutting though
epsilon = 0.1;
$fn = 50;
// Segments of the rounded corners
corner_fn = 12;

cell_w = box_size[0] + box_clearance;
cell_d = box_size[1] + box_clearance;

function body_width(n) = n*cell_w + (n-1)*fin + 2*wall;
function module_width(n) = body_width(n) + 2*rim;
available = (door_width - 2*side_margin - (modules-1)*module_gap)/modules;
fitting = [for (n = [1:20]) if (module_width(n) <= min(available, max_print_width)) n];
n_lanes = lanes > 0 ? lanes : max(concat([1], fitting));

// Width of the walls, and with the rims of the sides
width = body_width(n_lanes);
outer_width = module_width(n_lanes);
inner_width = width - 2*wall;
// Back face of the plate of the comb, and its front face. The plate of the second comb is in
// front of it, back to back
comb_y = back_wall + cell_d;
comb_front = comb_y + wall;
depth = comb_front + wall + (front_depth > 0 ? front_depth : cell_d) + wall;
// Height of the clicks over the floor, at the left and at the right end of the comb. They are
// different, so that each comb clicks in its own windows when they are back to back
click_z = [0.35, 0.7]*comb_height;
click_length = 8;
total_width = modules*outer_width + (modules-1)*module_gap;

echo(str("Module (w x d x h): ", outer_width, " x ", depth + rim, " x ", height,
         "  Boxes: ", modules, " x ", n_lanes, "  Total width: ", total_width,
         "  Free height over the floor of the basket: ", wall + box_length + comb_height + 5));
assert(outer_width <= max_print_width, "Module too wide for the printer, use more modules");
assert(total_width <= door_width - 2*side_margin, "Does not fit in the door, reduce lanes");
assert(front_height >= comb_height, "The comb would be higher than the front");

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

// Rounds convex corners of a 2D shape. Parts narrower than 2*radius disappear
module round_2d(radius)
{
    offset(r = radius, $fn = corner_fn) offset(delta = -radius) children();
}

// Side view of the basket: X is depth, Y is height. High at the back and lower at the front,
// with 45 degrees between both, as the walls of the can organizer
module side_outline_sharp()
{
    polygon([[0, 0], [depth, 0], [depth, front_height],
             [depth - (height - front_height), height], [0, height]]);
}

module side_outline()
{
    round_2d(corner_rounding) side_outline_sharp();
    // Back corners stay sharp, they are against the door, and so does the one on the bed
    intersection()
    {
        side_outline_sharp();
        union()
        {
            square([depth/2, height]);
            square([depth, front_height/2]);
        }
    }
}

// XZ plane, panel growing towards +Y from y = 0
module xz(thickness)
{
    multmatrix([[1,0,0,0], [0,0,1,0], [0,1,0,0], [0,0,0,1]])
    linear_extrude(height = thickness) children();
}

// YZ plane, panel growing towards +X from x = 0
module yz(thickness)
{
    multmatrix([[0,0,1,0], [1,0,0,0], [0,1,0,0], [0,0,0,1]])
    linear_extrude(height = thickness) children();
}

// Left side. The right one is the same, mirrored, with the windows of the clicks swapped
module side_wall(right = false)
{
    // Solid where the combs are, the clicks slide on it. Lattice at the back and at the front
    back_part = comb_y + border/2;
    front_start = comb_front + wall - border/2;
    yz(wall)
    difference()
    {
        side_outline();
        round_2d(rounding)
        intersection()
        {
            union()
            {
                lattice_holes(back_part, height, radius = 0);
                translate([front_start, 0]) lattice_holes(depth - front_start, height, radius = 0);
            }
            offset(delta = -border) side_outline_sharp();
        }
        // Windows for the clicks of both combs
        if (click > 0)
        for (c = [0, 1])
        translate([comb_y + c*wall - tolerance/2,
                   wall + click_z[(c + (right ? 1 : 0))%2] - (click_length + tolerance)/2])
        square([wall + tolerance, click_length + tolerance]);
    }
}

module screw_hole()
{
    rotate([-90, 0, 0])
    {
        translate([0, 0, -epsilon]) cylinder(d = screw_diam + tolerance, h = back_wall + 2*epsilon);
        // Countersunk, flush with the inner face so that boxes do not catch on it
        head = screw_head + tolerance;
        translate([0, 0, back_wall - head/2 + epsilon]) cylinder(d1 = 0, d2 = head, h = head/2);
    }
}

module back_panel()
{
    difference()
    {
        xz(back_wall)
        difference()
        {
            square([width, height]);
            // Holes between the solid bands
            translate([0, band - border])
            lattice_holes(width, height - 2*band + 2*border);
        }

        // Behind the boxes at both ends
        for (x = [wall + cell_w/2, width - wall - cell_w/2])
        translate([x, 0, height - band/2]) screw_hole();
    }
}

module front_panel()
{
    translate([0, depth - wall, 0])
    xz(wall)
    difference()
    {
        square([width, front_height]);
        lattice_holes(width, front_height);
    }
}

// Footprint, with the front corners rounded. A bigger radius would leave the corner thinner
// than the walls
module footprint()
{
    round_2d(wall + 0.3) square([width, depth]);
    square([width, depth/2]);
}

module floor_panel()
{
    linear_extrude(height = wall)
    difference()
    {
        footprint();
        lattice_holes(width, depth, floor_cell);
    }
}

// Thicker top edge of the front, growing outwards. 45 degrees at the bottom, to be printed,
// and at the top, following the sides. It goes around the corners to meet the ones of the sides
module front_rim()
{
    z = front_height - border;
    intersection()
    {
        translate([-rim, 0, 0]) yz(width + 2*rim)
        polygon([[depth - epsilon, z - rim - epsilon], [depth + rim, z], [depth + rim, front_height - rim],
                 [depth - epsilon, front_height + epsilon]]);
        linear_extrude(height = front_height + 1) offset(r = rim) footprint();
    }
}

// Thicker top edge of the left side, outside of it, along the top and the 45 degrees part.
// Its bottom is at 45 degrees too
module side_rim()
{
    top_end = depth - (height - front_height);
    // Strip of depth d under the edge from p1 to p2, longer at both ends to cover the corner
    module strip(p1, p2, d)
    {
        u = (p2 - p1)/norm(p2 - p1);
        n = [u[1], -u[0]];
        a = p1 - 10*u;
        b = p2 + 10*u;
        polygon([a - n, b - n, b + d*n, a + d*n]);
    }

    intersection()
    {
        translate([-rim, 0, 0]) yz(rim + epsilon) side_outline();
        for (edge = [[[0, height], [top_end, height]], [[top_end, height], [depth, front_height]]])
        hull()
        {
            translate([-epsilon, 0, 0]) yz(epsilon) strip(edge[0], edge[1], border + rim);
            translate([-rim, 0, 0]) yz(epsilon) strip(edge[0], edge[1], border);
        }
    }
}

module basket()
{
    front_rim();
    side_rim();
    translate([width, 0, 0]) mirror([1, 0, 0]) side_rim();
    intersection()
    {
        union()
        {
            floor_panel();
            back_panel();
            front_panel();
            side_wall();
            translate([width, 0, 0]) mirror([1, 0, 0]) side_wall(right = true);
        }
        // Rounds the corners of the front and the top
        linear_extrude(height = height) footprint();
        translate([-epsilon, 0, 0]) yz(width + 2*epsilon) side_outline();
    }
}

// Comb, in its place inside the basket: a plate in front of the boxes and fins between them.
// Fins rest on the back, and the clicks keep it from moving forward or up. With second = true,
// the same comb turned around, holding the row in front: fins rest on the front of the basket
module comb(second = false)
{
    if (second)
    translate([width, 2*comb_front, 0]) rotate([0, 0, 180]) comb();
    else
    translate([0, 0, wall])
    {
        plate_width = inner_width - 2*tolerance;
        translate([wall + tolerance, comb_y, 0])
        {
            xz(wall)
            difference()
            {
                union()
                {
                    // Only the top corners are rounded, the bottom ones are chamfered
                    round_2d(corner_rounding) square([plate_width, comb_height]);
                    polygon([[lead_in, 0], [plate_width - lead_in, 0], [plate_width, lead_in],
                             [plate_width, comb_height/2], [0, comb_height/2], [0, lead_in]]);
                }
                // One hole per box, fins are on the solid part between them
                for (i = [0:n_lanes-1])
                translate([i*(cell_w + fin) - tolerance + cell_w/2, comb_height/2])
                round_2d(rounding)
                offset(delta = -rib/2)
                polygon([[-cell_w/2, 0], [0, -(comb_height/2 - border)], [cell_w/2, 0], [0, comb_height/2 - border]]);
            }

            if (click > 0)
            for (right = [0, 1])
            translate([right*plate_width, 0, click_z[right]])
            mirror([right, 0, 0])
            click_bump();
        }

        fin_length = comb_y - back_wall - tolerance;
        for (i = [1:n_lanes-1])
        translate([wall + i*cell_w + (i-1)*fin, comb_y - fin_length, 0])
        yz(fin) fin_2d(fin_length, comb_height);
    }
}

// Side view of a fin: the top corner far from the plate is rounded and the bottom one chamfered
module fin_2d(length, height)
{
    translate([length, 0]) mirror([1, 0])
    union()
    {
        round_2d(corner_rounding) square([length, height]);
        square([length/2, height]);
        polygon([[0, 0], [length - lead_in, 0], [length, lead_in], [length, height/2], [0, height/2]]);
    }
}

// Bump at the left end of the plate, at 45 degrees at the top and at the bottom so that it
// clicks in and out of the window of the side
module click_bump()
{
    out = tolerance + click;
    l = click_length/2;
    xz(wall)
    polygon([[epsilon, -l], [epsilon, l], [-out, l - out], [-out, -l + out]]);
}

// Boxes standing in their place
module boxes(rows = 1)
{
    for (i = [0:n_lanes-1], j = [0:rows-1])
    translate([wall + i*(cell_w + fin) + box_clearance/2,
               (j == 0 ? back_wall : comb_front + wall) + box_clearance/2, wall])
    cube([box_size[0], box_size[1], box_length]);
}

// Some small things in front, only for the assembly
module small_things()
{
    for (p = [[0.1, 30, 60], [0.4, 50, 45], [0.75, 25, 70]])
    translate([width*p[0], comb_front + wall + 4, wall])
    cube([p[1], cell_d - 8, p[2]]);
}

module door()
{
    x0 = (total_width - door_width)/2 - rim;
    translate([x0, -18, -150])
    cube([door_width, 18, level_gap + box_length + 300]);
}

if (part == "basket") basket();
// Printed standing, as it is used
else if (part == "comb") translate([0, 0, -wall]) comb();
else if (part == "assembly")
{
    // Two levels: open baskets below, and boxes above, with one row or two
    color("BurlyWood") door();
    for (m = [0:modules-1]) translate([m*(outer_width + module_gap), 0, 0])
    {
        color("SteelBlue") basket();
        color("Khaki") small_things();

        rows = m == 0 ? 2 : 1;
        translate([0, 0, level_gap])
        {
            color("SteelBlue") basket();
            color("LightSteelBlue") comb();
            if (rows == 2) color("LightSteelBlue") comb(second = true);
            color("SaddleBrown") boxes(rows);
            if (rows == 1) color("Khaki") small_things();
        }
    }
}
