// Baskets for the inner side of a closet door, with the same look as the can organizer
// (033_can_organizer). Long boxes (sleeves of coffee capsules) stand at the back and small
// things go in front. A comb that can be taken out keeps the boxes upright, and a second one
// turned around holds another row in front. The deeper version has a third row, held by a third
// comb turned around too. Without combs the basket is open.
//
// The door is wider than the printer, so the width is split in modules that are placed side by
// side. Each one is screwed or glued to the door by its back.
//
// Print it standing on its floor (part = "basket", rows = 2 or 3), no supports needed. The comb
// is printed standing too (part = "comb"), and it is the same for both baskets.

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
// Rows of boxes. The first two are held by two combs back to back, and the third one by another
// comb turned around, in front of the second row
rows = 2; // [2, 3]
// Depth of the part in front of the last comb. 0 for another box
front_depth = 0;
// Front corner cut at an angle, seen from above, for the basket next to the free edge of the door:
// that corner moves towards the frame when the door opens. "right" is the side with x = width,
// that is on the left looking at the basket from the front
cut = "none"; // [none, right, left]
// Size of the cut: [along the front, along the side]
corner_cut = [16, 38];
// Height of the back and the sides
height = 75;
// Height of the front
front_height = 50;
// Height of the comb. Boxes have to be lifted this much to take them out
comb_height = 50;
// Bumps at the ends of the comb that click in the windows of the sides of the basket: how much
// they go into the sides. 0 to remove them
click = 1;
// Angle of the top of the clicks with the side: 45 comes out as easily as it goes in, more holds
// it better and 90 does not come out. The bottom is always 45, to go in and to be printed
click_angle = 60;
// Gap between each end of the comb and the side of the basket. Less gap is less play, and the
// clicks stay in on both sides even if the comb moves to one of them
comb_gap = 0.2;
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
// The floor carries the weight. With three rows it is deeper, so it is thicker
floor_wall = rows == 3 ? 3 : wall;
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
// Back face of the plate of the third comb, turned around, and front face of the last plate
third_y = comb_front + wall + cell_d;
last_front = rows == 3 ? third_y + wall : comb_front + wall;
depth = last_front + (front_depth > 0 ? front_depth : cell_d) + wall;
// Plates of the combs, [y of the back face, turned around]
plates = concat([[comb_y, 0], [comb_front, 1]], rows == 3 ? [[third_y, 1]] : []);
// Ends of the line of the corner cut, made at x = width and mirrored for the left, and its
// direction and its normal towards the outside
cut_a = [width - corner_cut[0], depth];
cut_b = [width, depth - corner_cut[1]];
cut_u = (cut_b - cut_a)/norm(cut_b - cut_a);
cut_n = [-cut_u[1], cut_u[0]];
// The cut is set for each basket with $cut, so that the assembly only cuts the last one
$cut = cut;
function cut_dir() = $cut == "right" ? 1 : $cut == "left" ? -1 : 0;
// Height of the clicks over the floor, at the left and at the right end of the comb. They are
// different, so that each comb clicks in its own windows when they are back to back
click_z = [0.35, 0.7]*comb_height;
click_length = 8;
total_width = modules*outer_width + (modules-1)*module_gap;

echo(str("Module (w x d x h): ", outer_width, " x ", depth + rim, " x ", height,
         "  Boxes: ", modules, " x ", n_lanes, " x ", rows, "  Total width: ", total_width,
         "  Free height over the floor of the basket: ", floor_wall + box_length + comb_height + 5));
assert(outer_width <= max_print_width, "Module too wide for the printer, use more modules");
assert(total_width <= door_width - 2*side_margin, "Does not fit in the door, reduce lanes");
assert(front_height >= comb_height, "The comb would be higher than the front");
assert(comb_gap + click <= wall, "The clicks would come out of the sides of the basket");
assert(rows == 2 || rows == 3, "Only 2 or 3 rows");
assert(cut == "none" || depth - corner_cut[1] >= last_front + border/2,
       "The corner cut reaches the windows of the last comb");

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

// Left side. The right one is the same, mirrored, with the windows of the clicks swapped. With
// cut = true, its front ends at the corner cut
module side_wall(right = false, cut = false)
{
    // Solid where the combs are, the clicks slide on it. Lattice between them: at the back, at the
    // front and, with three rows, in the middle. Parts too short for a lattice stay solid
    solid = concat([[comb_y, comb_front + wall]], rows == 3 ? [[third_y, third_y + wall]] : []);
    end = cut ? depth - corner_cut[1] : depth;
    edges = concat([0], [for (s = solid) each [s[0] + border/2, s[1] - border/2]], [end]);
    yz(wall)
    difference()
    {
        side_outline();
        round_2d(rounding)
        intersection()
        {
            union()
            for (k = [0:len(edges)/2 - 1])
            if (edges[2*k + 1] - edges[2*k] > 2*border + cell/2)
            translate([edges[2*k], 0]) lattice_holes(edges[2*k + 1] - edges[2*k], height, radius = 0);
            offset(delta = -border) side_outline_sharp();
        }
        // Windows for the clicks of all the combs. The ones turned around have the clicks swapped
        if (click > 0)
        for (plate = plates)
        translate([plate[0] - tolerance/2,
                   floor_wall + click_z[(plate[1] + (right ? 1 : 0))%2] - (click_length + tolerance)/2])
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

// With the corner cut, the lattice is shorter and leaves a solid border at the cut too
module front_panel()
{
    c = cut_dir() == 0 ? 0 : corner_cut[0];
    translate([0, depth - wall, 0])
    xz(wall)
    difference()
    {
        square([width, front_height]);
        translate([cut_dir() < 0 ? c : 0, 0]) lattice_holes(width - c, front_height);
    }
}

// Places the parts of the corner cut, made at x = width, at its side
module at_cut()
{
    if (cut_dir() < 0) translate([width, 0, 0]) mirror([1, 0, 0]) children();
    else children();
}

// Band along the line of the corner cut, between distances v1 and v2 from it (positive outside),
// longer by e at both ends
module cut_band(v1, v2, e = 5)
{
    polygon([cut_a - e*cut_u + v1*cut_n, cut_b + e*cut_u + v1*cut_n,
             cut_b + e*cut_u + v2*cut_n, cut_a - e*cut_u + v2*cut_n]);
}

// Footprint, with the front corners rounded. A bigger radius would leave the corner thinner
// than the walls
module footprint()
{
    if (cut_dir() == 0)
    round_2d(wall + 0.3) square([width, depth]);
    else
    round_2d(wall + 0.3)
    difference()
    {
        square([width, depth]);
        at_cut() cut_band(0, 50);
    }
    square([width, depth/2]);
}

module floor_panel()
{
    linear_extrude(height = floor_wall)
    difference()
    {
        footprint();
        if (cut_dir() == 0)
        lattice_holes(width, depth, floor_cell);
        // Solid border along the corner cut too
        else
        round_2d(rounding)
        intersection()
        {
            lattice_holes(width, depth, floor_cell);
            offset(delta = -border) footprint();
        }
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

// Top edges of the sides, seen from the side: the flat one and the one at 45 degrees
top_edges = [[[0, height], [depth - (height - front_height), height]],
             [[depth - (height - front_height), height], [depth, front_height]]];

// Strip of depth d under the edge from p1 to p2 of the side view, longer at both ends to cover
// the corner
module rim_strip(p1, p2, d)
{
    u = (p2 - p1)/norm(p2 - p1);
    n = [u[1], -u[0]];
    a = p1 - 10*u;
    b = p2 + 10*u;
    polygon([a - n, b - n, b + d*n, a + d*n]);
}

// Thicker top edge of the left side, outside of it, along the top and the 45 degrees part.
// Its bottom is at 45 degrees too. It goes epsilon into the side, as the front rim does, so that
// both are one piece: just touching, the right side and its rim would only share an edge,
// because 2D operations round the width a bit
module side_rim()
{
    intersection()
    {
        translate([-rim, 0, 0]) yz(rim + epsilon) side_outline();
        for (edge = top_edges)
        hull()
        {
            translate([-epsilon, 0, 0]) yz(2*epsilon) rim_strip(edge[0], edge[1], border + rim);
            translate([-rim, 0, 0]) yz(epsilon) rim_strip(edge[0], edge[1], border);
        }
    }
}

// The same thicker edge along the corner cut, following the top of the sides
module cut_rim()
{
    // Thin sheet at distance v outside the cut, with depth d under the top edge
    module sheet(edge, v, d)
    {
        intersection()
        {
            linear_extrude(height = height + 10) cut_band(v, v + epsilon, 10);
            translate([-10, 0, 0]) yz(width + 20) rim_strip(edge[0], edge[1], d);
        }
    }

    intersection()
    {
        at_cut()
        for (edge = top_edges)
        hull()
        {
            sheet(edge, -epsilon, border + rim);
            sheet(edge, rim, border);
        }
        rim_limit();
        translate([-rim - epsilon, 0, 0]) yz(width + 2*rim + 2*epsilon) side_outline();
    }
}

// Rims are at most rim away from the walls, and they go around the corners
module rim_limit()
{
    linear_extrude(height = height + 1) offset(r = rim) footprint();
}

module basket()
{
    front_rim();
    // The rim of the side of the corner cut ends at the cut
    if (cut_dir() < 0) intersection() { side_rim(); rim_limit(); }
    else side_rim();
    if (cut_dir() > 0) intersection() { translate([width, 0, 0]) mirror([1, 0, 0]) side_rim(); rim_limit(); }
    else translate([width, 0, 0]) mirror([1, 0, 0]) side_rim();
    if (cut_dir() != 0) cut_rim();
    intersection()
    {
        union()
        {
            floor_panel();
            back_panel();
            front_panel();
            side_wall(cut = cut_dir() < 0);
            translate([width, 0, 0]) mirror([1, 0, 0]) side_wall(right = true, cut = cut_dir() > 0);
            // Solid wall along the corner cut, it is the corner that gets the knocks
            if (cut_dir() != 0) at_cut() linear_extrude(height = height) cut_band(-wall, epsilon);
        }
        // Rounds the corners of the front and the top
        linear_extrude(height = height) footprint();
        translate([-epsilon, 0, 0]) yz(width + 2*epsilon) side_outline();
    }
}

// Comb, in its place inside the basket: a plate in front of the boxes and fins between them.
// Fins rest on the back, and the clicks keep it from moving forward or up. With position 1, the
// same comb turned around, holding the second row: fins rest on the front of the basket, or on
// the plate of the third comb, that is position 2
module comb(position = 0)
{
    if (position > 0)
    translate([width, comb_y + wall + plates[position][0], 0]) rotate([0, 0, 180]) comb();
    else
    translate([0, 0, floor_wall])
    {
        plate_width = inner_width - 2*comb_gap;
        translate([wall + comb_gap, comb_y, 0])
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
                translate([i*(cell_w + fin) - comb_gap + cell_w/2, comb_height/2])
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

        // Fins go epsilon into the plate, so that both are one piece
        fin_length = comb_y - back_wall - tolerance;
        for (i = [1:n_lanes-1])
        translate([wall + i*cell_w + (i-1)*fin, comb_y - fin_length, 0])
        yz(fin) fin_2d(fin_length + epsilon, comb_height);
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

// Bump at the left end of the plate. The bottom is at 45 degrees, so that it goes in and it can
// be printed, and the top at click_angle, that is what holds the comb in the window of the side
module click_bump()
{
    out = comb_gap + click;
    l = click_length/2;
    xz(wall)
    polygon([[epsilon, -l], [epsilon, l], [-out, l - out/tan(click_angle)], [-out, -l + out]]);
}

// Boxes standing in their place, in the first n rows
module boxes(n = 1)
{
    for (i = [0:n_lanes-1], j = [0:n-1])
    translate([wall + i*(cell_w + fin) + box_clearance/2,
               (j == 0 ? back_wall : plates[j][0] + wall) + box_clearance/2, floor_wall])
    cube([box_size[0], box_size[1], box_length]);
}

// Some small things in front, only for the assembly
module small_things()
{
    for (p = [[0.1, 30, 60], [0.4, 50, 45], [0.75, 25, 70]])
    translate([width*p[0], last_front + 4, floor_wall])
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
else if (part == "comb") translate([0, 0, -floor_wall]) comb();
else if (part == "assembly")
{
    // Two levels: open baskets below, and boxes above, all the rows in the first module and one
    // in the others
    color("BurlyWood") door();
    for (m = [0:modules-1]) translate([m*(outer_width + module_gap), 0, 0])
    let ($cut = m == modules - 1 ? cut : "none")
    {
        color("SteelBlue") basket();
        color("Khaki") small_things();

        filled = m == 0 ? rows : 1;
        translate([0, 0, level_gap])
        {
            color("SteelBlue") basket();
            for (c = [0:filled-1]) color("LightSteelBlue") comb(c);
            color("SaddleBrown") boxes(filled);
            if (filled == 1) color("Khaki") small_things();
        }
    }
}
