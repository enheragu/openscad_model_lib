// Shoji lamp with the size of a book, to be placed in a bookshelf.
// Covers, spine and top are lattices with paper glued on the inside. The other two sides (back
// and bottom) are solid: the lamp can stand on any of them, and the cable comes out of the
// corner between both.
//
// No glue is needed to join the parts. Spine and top have a tongue on each side, that gets into a
// groove of the covers, and everything is held by small ridges (same snap fit as in tea_tag).
//
// The LED strip is wound around a thin column, so that it points to the spine and the back instead
// of to the covers. Each cover looks like a pair of sliding doors: the column is behind the wide
// stile between them, which hides the darkest part of its shadow. It is also a pillar: it goes from
// one cover to the other, so that books can be placed on the lamp when it is lying down.
//
// PRINT THE HOLDER IN PETG, NOT IN PLA: the strip is glued to it, and PLA gets soft at 55-60 C.
// The other parts are far enough from the strip to be printed in wood PLA.
//
// All parts are printed flat, with the outer face on the bed. No supports needed.
//
// Axes: X from the back (0) to the spine, Y from bottom to top, Z from one cover to the other.

use <./../../utils/led_strip_holder.scad>

/** [Book size] **/
book_width = 145;
book_height = 210;
book_thickness = 50;

/** [Lattice] **/
// Frame around the covers
frame = 8;
// The lower part of the frame is wider, as in a real shoji. It also hides the rail of the holder
bottom_frame = 12;
// Frame around spine and top, as seen from outside (includes the thickness of the covers)
side_frame = 8;
// Wide stile between the two doors of each cover, in front of the column of the LED strip
stile = 10;
// Width of the bars of the lattice
bar = 2.1;
// Columns of each door
columns = 2;
rows = 5;

/** [LED strip and cable] **/
// Maximum width of the strip
strip_width = 10;
// Laps of the strip around the column
laps = 2;
cable_diam = 4;

/** [Thickness and joints] **/
wall = 3;
// Inner lip that aligns the panels and holds the lid
lip_width = 1.6;
lip_height = 3;
// Gap between the lips and the walls
tolerance = 0.25;
// Too loose: increase. Too hard: decrease. (steps of 0.05)
snap_interference = 0.25;
// Length of the tongues of spine and top
tongue = 1.2;
// Gap between the parts that do not need to flex
fit = 0.15;
// Size of the corner without walls where the cable comes out
cable_corner = 11;

/** [Other] **/
part = "assembly"; // [assembly, exploded, body, lid, spine, top, holder]
// Small quantity to ensure cutting through
epsilon = 0.1;
$fn = 60;

inner_thickness = book_thickness - 2*wall;
// Leaves some space to the paper of the top
holder_height = book_height - 20;
// From one cover to the other, with some space for the paper
holder_gap = 0.35;
holder_depth = inner_thickness - 2*holder_gap;
// The foot ends before the lip of the lid
foot_depth = inner_thickness - lip_height - holder_gap - 3;
snap = tolerance + snap_interference;

// [start, end] of each hole of the lattice, shared by covers, spine and top so that bars match
door = (book_width - 2*frame - stile)/2;
cell_x = (door - (columns-1)*bar)/columns;
cell_y = (book_height - frame - bottom_frame - (rows-1)*bar)/rows;
cells_x = [for (d = [0, 1], c = [0:columns-1])
            let (x = frame + d*(door + stile) + c*(cell_x + bar)) [x, x + cell_x]];
cells_y = [for (r = [0:rows-1]) let (y = bottom_frame + r*(cell_y + bar)) [y, y + cell_y]];

strip_length = led_strip_length(holder_height, laps);
// Paper is glued to the frames, without getting under the lips nor the rail of the holder
paper_side = wall + tolerance + lip_width + 0.5;
paper_bottom = max(paper_side, wall + led_rail_height() + 0.5);
paper_cover = [book_width - 2*paper_side, book_height - paper_side - paper_bottom];
paper_width = inner_thickness - 2*lip_height - 0.5;
echo(str("LED strip: ", round(strip_length), " mm"));
echo(str("Paper, covers (x2): ", paper_cover[0], " x ", paper_cover[1], " mm"));
echo(str("Paper, spine: ", book_height - 2*wall - 6, " x ", paper_width, " mm"));
echo(str("Paper, top: ", book_width - 2*wall - 6, " x ", paper_width, " mm"));
assert(frame - paper_side >= 2 && bottom_frame - paper_bottom >= 2 && side_frame - wall - lip_height >= 2, "There is no space to glue the paper to the frame");


// Tongue of a panel: X is the distance from its outer face, Y how much it sticks out. The slope is
// needed to print it without supports
module tongue_2d()
{
    polygon([[wall - tongue - 0.5, 0], [wall - 0.5, tongue], [wall, tongue], [wall, 0]]);
}

// Tongues of spine and top, in assembly position. With extra, the grooves where they go
module tongues(spine = true, top = true, extra = 0)
{
    margin = 8 - extra;
    for (z = [0, 1]) translate([0, 0, z*book_thickness]) mirror([0, 0, z]) translate([0, 0, wall])
    {
        if (spine) translate([book_width, book_height - margin, 0]) rotate([90, 0, 0])
            linear_extrude(book_height - 2*margin) rotate([0, 0, 180]) offset(delta = extra) tongue_2d();
        if (top) translate([margin, book_height, 0]) rotate([90, 0, 90])
            linear_extrude(book_width - 2*margin) rotate([0, 0, 180]) offset(delta = extra) tongue_2d();
    }
}

module cover_2d()
{
    difference()
    {
        square([book_width, book_height]);
        for (x = cells_x, y = cells_y)
            translate([x[0], y[0]]) square([x[1]-x[0], y[1]-y[0]]);
    }
}

// Outline of the walls, without the corner of the cable
module outline_2d(inset = 0)
{
    offset(delta = -inset)
    polygon([[cable_corner, 0], [book_width, 0], [book_width, book_height],
             [0, book_height], [0, cable_corner]]);
}

// Bar with a 45 degrees profile, along X or along Y
module ridge(length, size, along_y)
{
    rotate(along_y ? [-90, 0, 0] : [0, 90, 0]) rotate([0, 0, 45])
        linear_extrude(length, center = true) square(size*sqrt(2), center = true);
}

snap_low = wall + lip_height/2;
snap_high = book_thickness - snap_low;

// Grooves in the inner side of the walls, in assembly position
module snap_grooves(heights)
{
    size = snap_interference + 0.1;
    for (z = heights)
    {
        for (x = [wall, book_width - wall]) translate([x, book_height/2, z]) ridge(book_height - 40, size, true);
        for (y = [wall, book_height - wall]) translate([book_width/2, y, z]) ridge(book_width - 40, size, false);
    }
}

// Ridges of the lips. The ones of the body are only in the sides of spine and top
module snap_ridges(z, all_sides)
{
    inset = wall + tolerance;
    length = 14;
    for (x = all_sides ? [inset, book_width - inset] : [book_width - inset], y = [0.25, 0.75]*book_height)
        translate([x, y, z]) ridge(length, snap, true);
    for (y = all_sides ? [inset, book_height - inset] : [book_height - inset], x = [0.27, 0.73]*book_width)
        translate([x, y, z]) ridge(length, snap, false);
}

module body()
{
    rim = book_thickness - wall;
    difference()
    {
        linear_extrude(wall) cover_2d();
        tongues(extra = fit);
    }

    difference()
    {
        // Back and bottom walls
        translate([0, 0, wall - epsilon])
        linear_extrude(inner_thickness + epsilon)
        difference()
        {
            outline_2d();
            outline_2d(wall);
            // Space for the spine and top panels
            translate([book_width - wall - epsilon, wall]) square([wall + 2*epsilon, book_height]);
            translate([wall, book_height - wall - epsilon]) square([book_width, wall + 2*epsilon]);
        }

        snap_grooves([snap_high]);

        // Slot for the cable, open so that the plug does not need to fit
        slot = cable_diam + 2*tolerance;
        translate([cable_corner/2, cable_corner/2, rim - lip_height - slot/2])
        rotate([0, 0, 45]) rotate([0, 90, 0])
        {
            cylinder(d = slot, h = 6*wall, center = true);
            translate([-book_thickness/2, 0, 0]) cube([book_thickness, slot, 6*wall], center = true);
        }

        // Notch to open the lid with a nail
        translate([-epsilon, book_height/2 - 9, rim - 1.6]) cube([1.6 + epsilon, 18, 1.6 + epsilon]);
    }

    // Lip for the spine and top panels
    translate([0, 0, wall - epsilon])
    linear_extrude(lip_height + epsilon)
    intersection()
    {
        difference()
        {
            outline_2d(wall + tolerance);
            outline_2d(wall + tolerance + lip_width);
        }
        union()
        {
            translate([book_width - 2*wall, wall]) square([2*wall, book_height - 2*wall]);
            translate([wall, book_height - 2*wall]) square([book_width - 2*wall, 2*wall]);
        }
    }

    snap_ridges(snap_low, false);

    // Rail for the holder, in the bottom wall
    translate([book_width/2, wall, wall - epsilon]) led_holder_rail(holder_gap + epsilon, foot_depth);
}

// In assembly position
module lid()
{
    difference()
    {
        translate([0, 0, book_thickness - wall]) linear_extrude(wall) cover_2d();
        tongues(extra = fit);
    }

    translate([0, 0, book_thickness - wall - lip_height])
    linear_extrude(lip_height + epsilon)
    difference()
    {
        outline_2d(wall + tolerance);
        outline_2d(wall + tolerance + lip_width);
    }

    snap_ridges(snap_high, true);
}

// In assembly position
module spine_panel()
{
    difference()
    {
        translate([book_width - wall, wall + fit, wall])
            cube([wall, book_height - wall - fit, inner_thickness]);
        for (y = cells_y)
            translate([book_width - 2*wall, y[0], side_frame])
                cube([3*wall, y[1]-y[0], book_thickness - 2*side_frame]);
        snap_grooves([snap_low, snap_high]);
    }
    tongues(top = false);
}

// In assembly position
module top_panel()
{
    difference()
    {
        translate([wall + fit, book_height - wall, wall])
            cube([book_width - 2*wall - 2*fit, wall, inner_thickness]);
        for (x = cells_x)
            translate([x[0], book_height - 2*wall, side_frame])
                cube([x[1]-x[0], 3*wall, book_thickness - 2*side_frame]);
        snap_grooves([snap_low, snap_high]);
    }
    tongues(spine = false);
}

// Printed flat, as it is. IN PETG, see the note at the beginning
module holder()
{
    led_strip_holder(holder_height, holder_depth, foot_depth, strip_width, laps);
}

module holder_in_place()
{
    translate([book_width/2, wall + fit, wall + holder_gap]) holder();
}

module paper()
{
    thickness = 0.2;
    z = (book_thickness - paper_width)/2;
    color("Ivory")
    {
        // The corner next to the cable has to be cut
        for (z = [wall, book_thickness - wall - thickness])
            translate([0, 0, z]) linear_extrude(thickness)
            intersection()
            {
                translate([paper_side, paper_bottom]) square(paper_cover);
                outline_2d(paper_side);
            }
        translate([book_width - wall - thickness, wall + 3, z])
            cube([thickness, book_height - 2*wall - 6, paper_width]);
        translate([wall + 3, book_height - wall - thickness, z])
            cube([book_width - 2*wall - 6, thickness, paper_width]);
    }
}

module assembly(gap = 0)
{
    color("BurlyWood") body();
    color("White") translate([0, 0, gap*1.2]) holder_in_place();
    color("BurlyWood")
    {
        translate([gap, 0, 0]) spine_panel();
        translate([0, gap, 0]) top_panel();
        translate([0, 0, gap*2.4]) lid();
    }
    if (gap == 0) paper();
}

if (part == "assembly") assembly();
else if (part == "exploded") assembly(40);
else if (part == "body") body();
else if (part == "lid") translate([0, book_height, book_thickness]) rotate([180, 0, 0]) lid();
else if (part == "spine") translate([0, 0, book_width]) rotate([0, 90, 0]) spine_panel();
else if (part == "top") translate([0, 0, book_height]) rotate([-90, 0, 0]) top_panel();
else if (part == "holder")
{
    echo("Print the holder in PETG, PLA gets soft with the heat of the strip");
    holder();
}
