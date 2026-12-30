// Shoji lamp with the size of a book, to be placed in a bookshelf.
// Covers, spine, top and back are lattices with thin panels of white PETG glued on the inside, instead of
// paper. The back is part of the body, and only the bottom is solid.
//
// The cable goes through a round hole in the back or in the bottom, see cable_exit, and it is held by a
// clamp on the inside. The lamp is closed with a screw, hidden in the bottom.
//
// No glue is needed to join the parts. Spine and top have a tongue on each side, that gets into a
// groove of the covers, and everything is held by small ridges (same snap fit as in tea_tag).
//
// The LED strip is wound around a thin column, so that it points to the spine and the back instead
// of to the covers. Each cover looks like a pair of sliding doors: the column is behind the wide
// stile between them, which hides the darkest part of its shadow. The stiles have posts on the inside
// that rest on the column, so that books can be placed on the lamp when it is lying down.
// The holder is the same part as in the book lamp.
//
// PRINT THE HOLDER IN PETG, NOT IN PLA: the strip is glued to it, and PLA gets soft at 55-60 C.
// The other parts are far enough from the strip to be printed in wood PLA.
//
// All parts are printed flat, with the outer face on the bed. No supports needed.
//
// Axes: X from the back (0) to the spine, Y from bottom to top, Z from one cover to the other.

use <./../../utils/led_strip_holder.scad>
use <./../../utils/cord_clamp.scad>

/** [Book size] **/
book_width = 145;
book_height = 210;
book_thickness = 50;

/** [Lattice] **/
// Frame around the covers. The panels are glued to what the lips leave free of it
frame = 10;
// The lower part of the frame is wider, as in a real shoji. It also hides the rail of the holder
bottom_frame = 12;
// Frame around spine and top, as seen from outside (includes the thickness of the covers)
side_frame = 10;
// Wide stile between the two doors of each cover, in front of the column of the LED strip
stile = 10;
// Groove in the middle of the stile, so that it looks like the joint of the two doors: width and depth
door_joint = [0.8, 0.6];
// Width of the bars of the lattice
bar = 2.1;
// Columns of each door
columns = 2;
rows = 5;

// Panels of white PETG, instead of paper. Thinner ones let more light out, but they break when they are
// removed from the bed. The ridges of body and lid depend on it, export them again if it changes
panel_thickness = 0.6;
// Panels are kept in place while they are glued: the ones of the covers click under a small ridge of the
// posts, and the other two have a guide in each end. Gap around both, and how much the ridge sticks out
panel_gap = 0.2;
panel_click = 0.4;
// Guides of spine and top: length and width
guide = [8, 1.4];

/** [LED strip and cable] **/
// Where the cable comes out: back, or bottom to lay the lamp down with its back against the wall. With
// bottom it can not stand up
cable_exit = "back"; // [back, bottom]
// Maximum width of the strip
strip_width = 10;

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

/** [Other] **/
part = "assembly"; // [assembly, exploded, body, lid, spine, top, panel_cover, panel_spine, panel_back, panel_top, holder, clamp]
// Small quantity to ensure cutting through
epsilon = 0.1;
$fn = 60;

inner_thickness = book_thickness - 2*wall;
// Center of the cable, as close as possible to the corner between back and bottom
exit_bottom = cable_exit == "bottom";
exit_y = wall + cord_block_width()/2;
// In the bottom it leaves some space for the panel of the back
exit_x = exit_y + panel_thickness + panel_gap;
exit_z = book_thickness/2;
// Leaves some space to the panel of the top
holder_height = led_holder_height(book_height - 20);
holder_depth = led_holder_depth(strip_width);
// Lower side of the holder, centered between both covers
foot_z = (book_thickness - holder_depth)/2;
// Posts of the stiles: width, length along the stile, and gap to the column
post = [min(8, stile - 2), 6];
post_gap = 0.3;
// The upper ones have to be below the round end of the column, in high lamps
posts_y = [book_height/3, min(book_height*2/3, wall + holder_height - 40)];
snap = tolerance + snap_interference;

// [start, end] of each hole of the lattice, shared by covers, spine and top so that bars match
door = (book_width - 2*frame - stile)/2;
cell_x = (door - (columns-1)*bar)/columns;
cell_y = (book_height - frame - bottom_frame - (rows-1)*bar)/rows;
cells_x = [for (d = [0, 1], c = [0:columns-1])
            let (x = frame + d*(door + stile) + c*(cell_x + bar)) [x, x + cell_x]];
cells_y = [for (r = [0:rows-1]) let (y = bottom_frame + r*(cell_y + bar)) [y, y + cell_y]];

// With the cable in the back, its holes start over the clamp. If not, they are the ones of the spine, with
// the same panel. Its bars are printed standing, so they are a bit wider
back_bar = 3;
back_bottom = wall + cord_block_width() + panel_gap;
back_cells = [for (i = [0:rows-1]) let (y = cells_y[i], e = (back_bar - bar)/2)
    [i == 0 ? (exit_bottom ? y[0] : max(y[0], back_bottom + 3)) : y[0] + e, i == rows-1 ? y[1] : y[1] - e]];

// Lug of the lid for the screw, a countersunk M3x10: width, thickness. Hidden behind the bottom frame
lug = [9, 7.2];
lug_z = book_thickness - wall - 5;
lug_x = book_width*0.86;

strip_length = led_strip_length(holder_height);
assert(exit_z + cord_block_top() < book_thickness - wall - lip_height, "The book is too thin for the clamp");
assert(!exit_bottom || exit_x + cord_block_width()/2 < book_width/2 - 20, "The clamp hits the rail of the holder");
assert(foot_z > wall + lip_height + 1, "The book is too thin for that strip");
// Panels are glued to the frames, without getting under the lips nor the rail of the holder
panel_side = wall + tolerance + lip_width + 0.5;
panel_bottom = max(panel_side, wall + led_rail_height() + 0.5);
panel_cover = [book_width - 2*panel_side, book_height - panel_side - panel_bottom];
panel_width = inner_thickness - 2*lip_height - 0.5;
echo(str("LED strip: ", round(strip_length), " mm"));
// Guides, in the middle of the part of the frames that the panels touch
guides_y = [(wall + 3 + bottom_frame)/2, book_height - (wall + 3 + frame)/2];
guides_x = [(wall + 3 + frame)/2, book_width - (wall + 3 + frame)/2];
assert(frame - panel_side >= 2 && bottom_frame - panel_bottom >= 2 && side_frame - wall - lip_height >= 2, "There is no space to glue the panels to the frame");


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

// Outline of the walls
module outline_2d(inset = 0)
{
    offset(delta = -inset) square([book_width, book_height]);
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
    // The lid holds better: it has only one screw, and there is no need to open it
    length = all_sides ? 25 : 14;
    for (x = all_sides ? [inset, book_width - inset] : [book_width - inset], y = [0.25, 0.75]*book_height)
        translate([x, y, z]) ridge(length, snap, true);
    for (y = all_sides ? [inset, book_height - inset] : [book_height - inset], x = [0.27, 0.73]*book_width)
        translate([x, y, z]) ridge(length, snap, false);
}

// Places the children in the outer face of the bottom, with Z towards the inside
module at_screw()
{
    translate([lug_x, 0, lug_z]) rotate([-90, 0, 0]) children();
}

// Places the children where the cable goes in, in the outer face of the wall and with X towards the inside
module at_exit()
{
    if (exit_bottom) translate([exit_x, 0, exit_z]) rotate([0, 0, 90]) children();
    else translate([0, exit_y, exit_z]) children();
}

module body()
{
    difference()
    {
        union()
        {
            body_shell();
            // Block for the clamp, up from the cover
            at_exit() cord_block(exit_z - wall + epsilon, 1);
        }
        at_exit() cord_cut();
        at_screw() m3_countersunk_hole(wall + epsilon);
        door_groove();
        // Notch in the back wall, to open the lid with a fingernail or a flat screwdriver. Over a bar
        translate([-epsilon, cells_y[floor(rows/2)][1] + bar/2 - 7.5, book_thickness - wall - 1.2]) cube([1.5 + epsilon, 15, 2]);
    }
}

// Joint of the doors in the outer face of the body. The one of the lid is mirrored
module door_groove()
{
    translate([book_width/2 - door_joint[0]/2, bottom_frame, -epsilon])
        cube([door_joint[0], book_height - bottom_frame - frame, door_joint[1] + epsilon]);
}

module body_shell()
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
        for (y = back_cells) translate([-epsilon, y[0], side_frame])
            cube([wall + 2*epsilon, y[1] - y[0], book_thickness - 2*side_frame]);
    }

    // Guide for the panel of the back. Its other end is over the clamp
    translate([wall - epsilon, guides_y[1] - guide[1]/2, (book_thickness - guide[0])/2])
        cube([panel_thickness + 0.4 + epsilon, guide[1], guide[0]]);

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
    translate([book_width/2, wall, wall - epsilon]) led_holder_rail(foot_z - wall + epsilon, holder_depth);

    posts();
}

// Posts of the cover of the body, they almost touch the column. The ones of the lid are mirrored
module posts()
{
    for (y = posts_y) translate([book_width/2, y, wall])
    {
        translate([-post[0]/2, -post[1]/2, -epsilon])
            cube([post[0], post[1], foot_z - wall - post_gap + epsilon]);
        // Ridge over the panel
        translate([0, post[1]/2, panel_thickness + 0.2]) rotate([90, 0, 0]) linear_extrude(post[1])
            polygon([[-post[0]/2, 0], [-post[0]/2 - panel_click, 0.4], [-post[0]/2, 1.2],
                     [post[0]/2, 1.2], [post[0]/2 + panel_click, 0.4], [post[0]/2, 0]]);
    }
}

// In assembly position
module lid()
{
    difference()
    {
        translate([0, 0, book_thickness - wall]) linear_extrude(wall) cover_2d();
        tongues(extra = fit);
        translate([0, 0, book_thickness]) mirror([0, 0, 1]) door_groove();
    }

    translate([0, 0, book_thickness - wall - lip_height])
    linear_extrude(lip_height + epsilon)
    difference()
    {
        outline_2d(wall + tolerance);
        outline_2d(wall + tolerance + lip_width);
    }

    snap_ridges(snap_high, true);
    translate([0, 0, book_thickness]) mirror([0, 0, 1]) posts();

    // Lug for the screw
    difference()
    {
        height = book_thickness - wall - lug_z + lug[0]/2 + epsilon;
        translate([lug_x - lug[0]/2, wall + tolerance, lug_z - lug[0]/2]) cube([lug[0], lug[1], height]);
        at_screw() cylinder(d = 2.6, h = 20);
    }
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
    for (y = guides_y) translate([book_width - wall - panel_thickness - 0.4, y - guide[1]/2, (book_thickness - guide[0])/2])
        cube([panel_thickness + 0.4 + epsilon, guide[1], guide[0]]);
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
    for (x = guides_x) translate([x - guide[1]/2, book_height - wall - panel_thickness - 0.4, (book_thickness - guide[0])/2])
        cube([guide[1], panel_thickness + 0.4 + epsilon, guide[0]]);
}

// Printed flat, as it is. IN PETG, see the note at the beginning
module holder()
{
    led_strip_holder(holder_height, strip_width);
}

module holder_in_place()
{
    translate([book_width/2, wall + fit, foot_z]) holder();
}

// Panel of a cover, in 2D. The same part goes in the body and, turned around, in the lid. It has the cuts
// for the clamp in both exits and for the lug of the lid, all of them hidden behind the frame
module panel_cover_2d()
{
    gap = panel_gap;
    difference()
    {
        intersection()
        {
            translate([panel_side, panel_bottom]) square(panel_cover);
            outline_2d(panel_side);
        }
        // Holes for the posts
        for (y = posts_y) translate([book_width/2 - post[0]/2 - gap, y - post[1]/2 - gap])
            square([post[0] + 2*gap, post[1] + 2*gap]);
        depth = cord_depth() + gap;
        width = wall + cord_block_width() + gap;
        square([depth, width]);
        square([max(width, book_width - lug_x + lug[0]/2 + gap), max(depth, wall + tolerance + lug[1] + gap)]);
    }
}

// In assembly position
module panel_body() { translate([0, 0, wall]) linear_extrude(panel_thickness) panel_cover_2d(); }

module panel_lid()
{
    translate([book_width, 0, book_thickness - wall - panel_thickness]) mirror([1, 0, 0])
        linear_extrude(panel_thickness) panel_cover_2d();
}

module panel_spine()
{
    difference()
    {
        translate([book_width - wall - panel_thickness, wall + 3, (book_thickness - panel_width)/2])
            cube([panel_thickness, book_height - 2*wall - 6, panel_width]);
        for (y = guides_y) translate([book_width - 2*wall, y - guide[1]/2 - panel_gap, (book_thickness - guide[0])/2 - panel_gap])
            cube([2*wall, guide[1] + 2*panel_gap, guide[0] + 2*panel_gap]);
    }
}

// Only with the cable in the back, with the other exit it is another panel_spine
module panel_back()
{
    if (exit_bottom) translate([book_width, 0, 0]) mirror([1, 0, 0]) panel_spine();
    else difference()
    {
        translate([wall, back_bottom, (book_thickness - panel_width)/2])
            cube([panel_thickness, book_height - wall - 3 - back_bottom, panel_width]);
        translate([0, guides_y[1] - guide[1]/2 - panel_gap, (book_thickness - guide[0])/2 - panel_gap])
            cube([2*wall, guide[1] + 2*panel_gap, guide[0] + 2*panel_gap]);
    }
}

module panel_top()
{
    difference()
    {
        translate([wall + 3, book_height - wall - panel_thickness, (book_thickness - panel_width)/2])
            cube([book_width - 2*wall - 6, panel_thickness, panel_width]);
        for (x = guides_x) translate([x - guide[1]/2 - panel_gap, book_height - 2*wall, (book_thickness - guide[0])/2 - panel_gap])
            cube([guide[1] + 2*panel_gap, 2*wall, guide[0] + 2*panel_gap]);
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
    // They would hide the other parts in the exploded view
    if (gap == 0) color("Ivory") { panel_body(); panel_lid(); panel_spine(); panel_back(); panel_top(); }
    at_exit() translate([0, 0, gap*0.8])
    {
        // The clamp, over its place in the exploded view
        color("White") cord_bar();
        for (y = [-1, 1]*cord_screw_y()) translate([cord_screw_x(), y, cord_screw_z()]) rotate([180, 0, 0]) m25_screw();
    }
    // Drawn next to its place in the exploded view
    translate([0, 0, gap*2.4]) at_screw() translate([0, 0, -gap*0.5]) m3_screw();
}

if (part == "assembly") assembly();
else if (part == "exploded") assembly(40);
else if (part == "body") body();
else if (part == "lid") translate([0, book_height, book_thickness]) rotate([180, 0, 0]) lid();
else if (part == "spine") translate([0, 0, book_width]) rotate([0, 90, 0]) spine_panel();
else if (part == "top") translate([0, 0, book_height]) rotate([-90, 0, 0]) top_panel();
// The outer face of the panels is the one on the bed, for its texture
// Two of them, one for body and one for lid
else if (part == "panel_cover") linear_extrude(panel_thickness) panel_cover_2d();
else if (part == "panel_spine") translate([0, 0, book_width - wall]) rotate([0, 90, 0]) panel_spine();
else if (part == "panel_back") translate([0, 0, -wall]) rotate([0, -90, 0]) panel_back();
else if (part == "panel_top") translate([0, 0, book_height - wall]) rotate([-90, 0, 0]) panel_top();
else if (part == "clamp") cord_bar_print();
else if (part == "holder")
{
    echo("Print the holder in PETG, PLA gets soft with the heat of the strip");
    holder();
}
