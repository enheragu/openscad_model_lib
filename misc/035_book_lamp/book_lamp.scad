// Lamp that looks like a hardcover book, with an NFC tag in the spine to open its digital version.
// The light comes out of the pages and of the title, both in the spine and in the front cover.
//
// Covers and spine are printed flat, with the outer face on the bed. Letters are white and flush with it:
// they only take the first two layers, and there is nothing behind them, so that the light gets out.
// The rest is the color of the book, and white card is glued inside to reflect the light.
//
// Pages are a white box with thin walls. Covers and spine are glued together, and the pages slide
// into them and are held by two small ridges, so that the LED strip can be reached.
// The strip is wound around a column inside the pages: one side points to the spine and the other
// one to the pages.
//
// PRINT THE HOLDER IN PETG, NOT IN PLA: the strip is glued to it, and PLA gets soft at 55-60 C.
// The cable goes through a round hole in the pages, see cable_exit, and it is held by a clamp on the
// inside. The lamp is closed with a screw, in the bottom of the spine and between both covers, so that it
// can not be seen.
//
// PETG is also better for the pages, as their walls are thin and close to the strip.
//
// Axes: X from the spine (0) to the pages, Y from bottom to top, Z from the back cover (0) to the
// front one.

use <./../../utils/led_strip_holder.scad>
use <./../../utils/cord_clamp.scad>

/** [Book] **/
book = "skinner"; // [skinner, fine, custom]

/** [Custom book] **/
// Width, height and thickness (at least 33). From 210 mm high, the holder is always the same part
custom_size = [145, 210, 50];
// Lines of the title in the spine, read from top to bottom, and size of the letters
custom_spine_title = ["Title"];
custom_spine_title_size = 12;
custom_spine_author = ["Name", "Surname"];
custom_spine_author_size = 5;
custom_front_title = ["Title"];
custom_front_title_size = 12;
custom_front_author = "Name Surname";
custom_front_author_size = 7;

/** [Text] **/
font = "Georgia:style=Bold";
// Makes the letters a bit thicker, so that thin strokes also let the light out
text_offset = 0.1;

/** [NFC tag] **/
nfc_diameter = 25;
nfc_thickness = 0.8;
// Mark in the spine, to know where the tag is
nfc_svg_path = "./../030_nfc_keyring/svg/nfc_logo.svg";
// Distance from the top of the book to the center of the tag. It is there because phones usually have the
// antenna in their upper part, and the shelf is in the way when the tag is in the bottom
nfc_distance = 23;

/** [LED strip and cable] **/
// Where the cable comes out: opposite to the spine (pages), or in the bottom, next to the spine or at the
// other end, to lay the book down against the wall. With the bottom ones it can not stand up
cable_exit = "pages"; // [pages, bottom_spine, bottom_pages]
// Maximum width of the strip
strip_width = 10;

/** [Covers] **/
// Thickness of covers and spine
cover = 2;
// White letters and lines: two layers. The second one is wider, so that they are locked in the color
ink_layer = 0.2;
ink_lock = 0.3;
// Behind them there is a pocket for each text. Thickness that is left there, and margin around the text
pocket_skin = 0.8;
pocket_margin = 1;
// The mark of the NFC tag and the corners of the front glow with the color of the book: they are a shallow
// drawing outside, hollow on the inside, and only this colored skin is left between both. Depth of the
// drawing and thickness of the skin
mark_depth = 0.4;
mark_skin = 0.4;
// Corners of the front: distance to the edges, length of the outer line, and distance to the inner one
corner_margin = 9;
corner_length = 30;
corner_gap = 3.4;
// Width of the groove of the covers next to the spine
hinge_width = 5;
hinge_depth = 0.8;
// How much the covers stick out of the pages
square_width = 3;
chamfer = 0.6;

/** [Pages] **/
// Exactly two lines of 0.42. Each extra line takes more than 20% of the light
page_wall = 0.84;
// Gussets on the inside, so that these thin walls do not shake while printing: depth and distance
// between them. 0 depth to remove them
gusset_depth = 8;
gusset_spacing = 28;
// Groups of pages are a bit longer or shorter than the others, up to this distance
page_roughness = 0.3;
// Height of each group of pages, use a multiple of the layer height
page_step = 0.6;
page_floor = 1.2;
// The floor is only a frame with a bar in the middle, as the back cover is behind it. Width of the frame,
// enough for the gussets, and of its lower side, where the holder, the clamp and the wires are
page_frame = 14;
page_frame_bottom = 26;

/** [Other] **/
// Front and spine have two files each, for both colors
part = "assembly"; // [assembly, exploded, back, front_color, front_ink, spine_color, spine_ink, pages, holder, clamp]
// Gap between the parts that slide
tolerance = 0.2;
// Small quantity to ensure cutting through
epsilon = 0.1;
$fn = 60;

// [size, title in the spine, size, author in the spine, size, title in the cover, size,
//  author in the cover, size, color of the preview]
info = book == "skinner" ? [[145, 210, 50],
                            ["Más allá de la", "libertad y la dignidad"], 7.8, ["B. F.", "Skinner"], 6,
                            ["Más allá", "de la libertad", "y la dignidad"], 10, "B. F. Skinner", 7, "SteelBlue"]
     : book == "fine"    ? [[155, 230, 45],
                            ["Patriarchy Inc."], 13, ["Cordelia", "Fine"], 5.8,
                            ["Patriarchy", "Inc."], 15, "Cordelia Fine", 8, "FireBrick"]
     : [custom_size, custom_spine_title, custom_spine_title_size, custom_spine_author, custom_spine_author_size,
        custom_front_title, custom_front_title_size, custom_front_author, custom_front_author_size, "SeaGreen"];

book_width = info[0][0];
book_height = info[0][1];
book_thickness = info[0][2];
nfc_y = book_height - nfc_distance;

// Frame in the inner side of the spine: covers are glued to its long sides
rim_height = 6;
rim_width = 2;
// The box of the pages
pages_x = [cover + rim_height + tolerance, book_width - square_width];
pages_y = [square_width, book_height - square_width];
pages_z = [cover + tolerance/2, book_thickness - cover - tolerance/2];
// The upper wall of the pages goes over the frame of the spine, almost up to the spine, and this is what
// the frame leaves free there
pages_over = page_wall + page_roughness + 0.25;
// The bottom wall is thicker, as it holds the rail
bottom_wall = 2;
// The same holder for all the books, and for the shoji lamp
holder_height = led_holder_height(book_height - 20);
holder_depth = led_holder_depth(strip_width);
foot_z = (book_thickness - holder_depth)/2;
holder_x = (cover + pages_x[1] - page_wall)/2;

exit_bottom = cable_exit != "pages";
// Center of the cable, as close as possible to the corners. The bar of the clamp needs some space next to
// the walls, and next to the reinforcement of the screw
exit_y = pages_y[0] + bottom_wall + cord_block_width()/2;
exit_x = cable_exit == "bottom_spine" ? pages_x[0] + 1.5 + cord_block_width()/2
                                      : pages_x[1] - page_roughness - page_wall - cord_block_width()/2;
// Countersunk M3x10 that holds the pages: it goes through the frame of the spine into the lower tongue.
// Distance from the outer face of the spine, and place of the head between the edges of the covers
screw_x = cover + 3.1;
screw_y = 0.8;
screw_boss = 10;

echo(str("LED strip: ", round(led_strip_length(holder_height)), " mm"));
echo(str("White card inside of the pages: ", floor(pages_x[1] - pages_x[0] - 12), " x ", floor(pages_y[1] - pages_y[0] - 32), " mm"));
assert(foot_z > pages_z[0] + page_floor, "The book is too thin for that strip");
assert(book_thickness >= 33, "The book is too thin for the screw that closes it");
assert(page_roughness < page_wall/2, "There would be holes between the pages");


// One line of a text
module line_2d(text_lines, size, spacing, i)
{
    translate([0, ((len(text_lines) - 1)/2 - i)*spacing])
        offset(delta = text_offset)
        text(text_lines[i], size = size, font = font, halign = "center", valign = "baseline", $fn = 24);
}

// A text, or the pockets behind each of its lines
module lines(text_lines, size, spacing, pocket = false)
{
    for (i = [0:len(text_lines)-1])
        if (pocket) offset(r = pocket_margin) hull() line_2d(text_lines, size, spacing, i);
        else line_2d(text_lines, size, spacing, i);
}

module rule(size, pocket = false)
{
    offset(delta = pocket ? pocket_margin : 0) square(size);
}

/* Spine */

// White letters and lines, or the pockets behind them. X is Z of the book, as seen from outside
module spine_art_2d(pocket = false)
{
    margin = 8;
    line = 1.2;
    // From bottom to top: author between two lines, title, double line and mark of the NFC tag
    author_lines = [10.8, 33.8];
    author_y = (author_lines[0] + author_lines[1] + line)/2 - 1;
    top = nfc_y - nfc_diameter/2 - 6 - line;

    for (y = [author_lines[0], author_lines[1], top - 2.6, top])
        translate([margin, y]) rule([book_thickness - 2*margin, line], pocket);

    translate([book_thickness/2, author_y - info[4]/2 + 1]) lines(info[3], info[4], 8, pocket);

    translate([book_thickness/2, (author_lines[1] + line + top - 2.6)/2]) rotate([0, 0, -90])
        translate([0, -info[2]*0.4]) lines(info[1], info[2], info[2]*1.8, pocket);
}

// Extrudes a 2D drawing between two depths from the outer face of the spine
module in_spine(from, to)
{
    translate([to, 0, 0]) rotate([0, -90, 0]) linear_extrude(to - from) children();
}

// Places the children in the head of the screw, with Z towards the inside
module at_screw()
{
    translate([screw_x, screw_y, book_thickness/2]) rotate([-90, 0, 0]) children();
}

module spine_color()
{
    difference()
    {
        spine();
        in_spine(-epsilon, pocket_skin + epsilon) spine_art_2d();
        in_spine(ink_layer, 2*ink_layer) offset(delta = ink_lock) spine_art_2d();
        in_spine(pocket_skin, cover + epsilon) spine_art_2d(pocket = true);
    }
}

module spine_ink()
{
    in_spine(0, ink_layer) spine_art_2d();
    in_spine(ink_layer, 2*ink_layer) offset(delta = ink_lock) spine_art_2d();
}

module spine()
{
    difference()
    {
        union()
        {
            spine_shell();
            translate([cover - epsilon, screw_y, (book_thickness - screw_boss)/2])
                cube([rim_height + epsilon, pages_y[0] - screw_y + 1.4, screw_boss]);
        }
        at_screw() m3_countersunk_hole(6);
    }
}

module spine_shell()
{
    z = [cover + 0.1, book_thickness - cover - 0.1];
    end_wall = 1.4;

    difference()
    {
        // Long edges are chamfered
        hull()
        {
            translate([chamfer*2, 0, 0]) cube([cover - chamfer*2, book_height, book_thickness]);
            translate([0, chamfer, chamfer*2]) cube([1, book_height - 2*chamfer, book_thickness - 4*chamfer]);
        }
        in_spine(-epsilon, mark_depth) nfc_mark_2d();
        in_spine(mark_depth + mark_skin, cover + epsilon) nfc_mark_2d();
    }

    // Frame, with notches for the teeth of the covers
    difference()
    {
        translate([cover - epsilon, 0, 0]) rotate([90, 0, 90]) linear_extrude(rim_height + epsilon) difference()
        {
            translate([pages_y[0], z[0]]) square([pages_y[1] - pages_y[0] - pages_over, z[1] - z[0]]);
            translate([pages_y[0] + end_wall, z[0] + rim_width])
                square([pages_y[1] - pages_y[0] - pages_over - 2*end_wall, z[1] - z[0] - 2*rim_width]);
        }
        for (y = teeth_y)
            translate([cover + rim_height - tooth[0] - tolerance, y - tooth[1]/2 - 0.1, 0])
                cube([rim_height, tooth[1] + 0.2, book_thickness]);
    }

    // Headband
    translate([cover + 0.9, pages_y[1] + 0.6, z[0]]) cylinder(d = 2.4, h = z[1] - z[0], $fn = 24);

    // Ring for the NFC tag
    translate([cover - epsilon, nfc_y, book_thickness/2]) rotate([0, 90, 0]) difference()
    {
        cylinder(d = nfc_diameter + 2*tolerance + 2.4, h = nfc_thickness + epsilon);
        translate([0, 0, -epsilon]) cylinder(d = nfc_diameter + 2*tolerance, h = nfc_thickness + 4*epsilon);
    }
}

module nfc_mark_2d()
{
    translate([book_thickness/2, nfc_y])
    {
        resize([14, 0], auto = true) import(nfc_svg_path, center = true);
        // Arcs around the tag, as most of the tags do not let the light of the mark go through
        difference()
        {
            circle(d = nfc_diameter + 6.4);
            circle(d = nfc_diameter + 4);
            for (a = [45, 135]) rotate(a) square([2*nfc_diameter, 8], center = true);
        }
    }
}

/* Covers */

// They get into the frame of the spine, to place the covers when they are glued
tooth = [3, 12, 1.6];
teeth_y = [0.2, 0.8]*book_height;

// Plate with the outer face on Z = 0
module cover_plate()
{
    start = cover + 0.05;
    length = book_width - start;
    difference()
    {
        translate([start, 0, 0]) hull()
        {
            translate([0, 0, chamfer]) cube([length, book_height, cover - chamfer]);
            translate([0, chamfer, 0]) cube([length - chamfer, book_height - 2*chamfer, cover]);
        }
        // Groove next to the spine
        translate([cover + 8, 0, 0]) rotate([90, 0, 0]) translate([0, 0, -book_height - epsilon])
            linear_extrude(book_height + 2*epsilon)
            polygon([[-hinge_width/2 - epsilon, -epsilon], [hinge_width/2 + epsilon, -epsilon],
                     [hinge_width/2 - hinge_depth, hinge_depth], [-hinge_width/2 + hinge_depth, hinge_depth]]);
    }
    for (y = teeth_y)
        translate([cover + rim_height - tooth[0], y - tooth[1]/2, cover - epsilon])
            cube([tooth[0], tooth[1], tooth[2] + epsilon]);
}

module back_cover()
{
    cover_plate();
}

// Space for the drawings, between the groove and the edge
front_x = [cover + 8 + hinge_width/2, book_width];

// White letters and line, or the pockets behind them
module front_art_2d(pocket = false)
{
    center = (front_x[0] + front_x[1])/2;
    translate([center, book_height*0.68]) lines(info[5], info[6], info[6]*1.8, pocket);
    translate([center, 26]) lines([info[7]], info[8], 0, pocket);
    translate([center - 15, 44]) rule([30, 1.2], pocket);
}

// Two lines in each corner, as in old bindings. They are not a closed frame, as the cover would be weak
module front_corners_2d()
{
    line = 1.2;
    size = [front_x[1] - front_x[0], book_height];
    translate([front_x[0], 0]) for (i = [0, 1], j = [0, 1])
        translate([i*size[0], j*size[1]]) mirror([i, 0]) mirror([0, j])
            for (k = [0, 1]) translate([1, 1]*(corner_margin + k*corner_gap))
            {
                square([corner_length - 2.5*k*corner_gap, line]);
                square([line, corner_length - 2.5*k*corner_gap]);
            }
}

// Extrudes a 2D drawing between two depths from the outer face of the front cover
module in_front(from, to)
{
    translate([0, 0, book_thickness - to]) linear_extrude(to - from) children();
}

module front_color()
{
    difference()
    {
        front_cover();
        in_front(-epsilon, pocket_skin + epsilon) front_art_2d();
        in_front(ink_layer, 2*ink_layer) offset(delta = ink_lock) front_art_2d();
        in_front(pocket_skin, cover + epsilon) front_art_2d(pocket = true);
    }
}

module front_ink()
{
    in_front(0, ink_layer) front_art_2d();
    in_front(ink_layer, 2*ink_layer) offset(delta = ink_lock) front_art_2d();
}

module front_cover()
{
    difference()
    {
        translate([0, 0, book_thickness]) mirror([0, 0, 1]) cover_plate();
        in_front(-epsilon, mark_depth) front_corners_2d();
        in_front(mark_depth + mark_skin, cover + epsilon) front_corners_2d();
    }
    // Ridges that keep the pages in place
    ridge = 40;
    for (y = [1/3, 2/3]*book_height)
        translate([pages_x[1] + tolerance, y + ridge/2, book_thickness - cover]) rotate([90, 0, 0])
            linear_extrude(ridge) polygon([[0, 0.1], [0, -0.6], [0.6, -0.6], [1.6, 0.1]]);
}

/* Pages */

// Places the children in the outer face of the pages, with X towards the inside
module at_exit()
{
    if (exit_bottom) translate([exit_x, pages_y[0], book_thickness/2]) rotate([0, 0, 90]) children();
    else translate([pages_x[1], exit_y, book_thickness/2]) mirror([1, 0, 0]) children();
}

module pages()
{
    difference()
    {
        union()
        {
            pages_shell();
            // Behind the irregular face of the pages
            at_exit() cord_block(book_thickness/2 - pages_z[0], exit_bottom ? 1 : page_roughness + 0.1);
            pages_screw_block();
        }
        at_exit() cord_cut();
        at_screw() cylinder(d = 2.6, h = 20);
    }
}

// It makes the tongue thicker where the screw goes in. With a slope, to print it without supports
module pages_screw_block()
{
    start = pages_y[0] + 1.4 + tolerance;
    end = screw_y + 10.5;
    z = [(book_thickness - screw_boss)/2, (book_thickness + screw_boss)/2];
    translate([pages_x[0] - rim_height + 2, 0, 0]) rotate([90, 0, 90])
        linear_extrude(cable_exit == "bottom_spine" ? rim_height - 0.6 : rim_height + 5)
        polygon([[start, z[0] - end + start], [end, z[0]], [end, z[1]], [start, z[1]]]);
}

module pages_shell()
{
    steps = floor((pages_z[1] - pages_z[0])/page_step);
    top = pages_z[1];
    // Different for each side
    rough = [for (side = [0:2]) rands(0, page_roughness, steps, 10 + side)];

    for (i = [0:steps-1])
    {
        z = pages_z[0] + i*page_step;
        // First and last pages are complete, as they touch the covers
        edge = i == 0 || i >= steps - 2;
        r = [for (side = [0:2]) edge ? 0 : rough[side][i]];
        height = i == steps - 1 ? top - z : page_step + 0.01;
        translate([0, 0, z]) linear_extrude(height) difference()
        {
            union()
            {
                translate([pages_x[0], pages_y[0] + r[0]])
                    square([pages_x[1] - r[1] - pages_x[0], pages_y[1] - r[2] - pages_y[0] - r[0]]);
                // The upper wall goes over the frame of the spine, up to the headband
                translate([cover + 2.3, pages_y[1] - 5]) square([rim_height, 5 - r[2]]);
            }
            translate([0, pages_y[0] + bottom_wall])
                square([pages_x[1] - r[1] - page_wall, pages_y[1] - r[2] - page_wall - pages_y[0] - bottom_wall]);
        }
    }

    pages_floor();
    // Makes the open side more rigid
    translate([pages_x[0], pages_y[0] + 1, pages_z[0]])
        cube([1.6, pages_y[1] - pages_y[0] - 1.5, page_floor + 3]);

    pages_tongue();
    if (gusset_depth > 0) pages_gussets();

    translate([holder_x, pages_y[0] + bottom_wall, pages_z[0] + page_floor - epsilon])
        led_holder_rail(foot_z - pages_z[0] - page_floor + epsilon, holder_depth);
}

module pages_floor()
{
    x = [pages_x[0] + page_frame, pages_x[1] - page_frame];
    y = [pages_y[0] + page_frame_bottom, pages_y[1] - page_frame];
    window = (y[1] - y[0] - page_frame)/2;

    translate([0, 0, pages_z[0]]) linear_extrude(page_floor) difference()
    {
        translate([pages_x[0], pages_y[0] + 1])
            square([pages_x[1] - pages_x[0] - 0.5, pages_y[1] - pages_y[0] - 1.5]);
        for (start = [y[0], y[1] - window])
            translate([x[0], start]) offset(r = 5) offset(delta = -5) square([x[1] - x[0], window]);
    }
}

// Small triangles between the floor and the walls, up to two thirds of their height
module pages_gussets()
{
    height = (pages_z[1] - pages_z[0])*2/3;
    // They start inside of the wall, at a point that is solid in all the groups of pages
    root = page_roughness + 0.3;
    module gusset()
    {
        translate([0, page_wall/2, pages_z[0]]) rotate([90, 0, 0]) linear_extrude(page_wall)
            polygon([[0, 0], [-gusset_depth - page_wall, 0], [-gusset_depth - page_wall, page_floor],
                     [-page_wall + root, height], [0, height]]);
    }
    // Wall opposite to the spine. The first one is over the clamp
    for (y = [pages_y[0] + gusset_spacing + 4 : gusset_spacing : pages_y[1] - gusset_spacing/3])
        translate([pages_x[1] - root, y, 0]) gusset();
    // Upper wall
    for (x = [pages_x[0] + gusset_spacing : gusset_spacing : pages_x[1] - gusset_spacing/3])
        translate([x, pages_y[1] - root, 0]) rotate([0, 0, 90]) gusset();
}

// It gets into the lower part of the frame of the spine, so that the pages are centered and there are no gaps
module pages_tongue()
{
    z = [cover + rim_width + 0.5, book_thickness - cover - rim_width - 0.5];
    length = rim_height - 2;

    translate([pages_x[0], pages_y[0] + 1.4 + tolerance + 1.2, 0]) rotate([90, 0, 0]) linear_extrude(1.2)
        polygon([[8, pages_z[0]], [0, pages_z[0]], [0, z[0]], [-length, z[0] + length], [-length, z[1]], [8, z[1]]]);
}

/* LED strip */

// Printed flat, as it is. IN PETG, see the note at the beginning
module holder()
{
    led_strip_holder(holder_height, strip_width);
}

module holder_in_place()
{
    translate([holder_x, pages_y[0] + bottom_wall + 0.15, foot_z]) holder();
}

/* Views */

module assembly(gap = 0)
{
    translate([0, 0, -gap]) color(info[9]) back_cover();
    translate([0, 0, gap*1.6]) { color(info[9]) front_color(); color("White") front_ink(); }
    translate([-gap, 0, 0]) { color(info[9]) spine_color(); color("White") spine_ink(); }
    color("Ivory") pages();
    color("White") translate([0, 0, gap*0.9]) holder_in_place();
    at_exit() translate([0, 0, gap*1.2])
    {
        // The clamp, over its place in the exploded view
        color("White") cord_bar();
        for (y = [-1, 1]*cord_screw_y()) translate([cord_screw_x(), y, cord_screw_z()]) rotate([180, 0, 0]) m25_screw();
    }
    translate([-gap, 0, 0]) at_screw() translate([0, 0, -gap*0.4]) m3_screw();
}

if (part == "assembly") assembly();
else if (part == "exploded") assembly(45);
else if (part == "back") translate([-cover, 0, 0]) back_cover();
else if (part == "front_color") translate([book_width, 0, book_thickness]) rotate([0, 180, 0]) front_color();
else if (part == "front_ink") translate([book_width, 0, book_thickness]) rotate([0, 180, 0]) front_ink();
else if (part == "spine_color") translate([book_thickness, 0, 0]) rotate([0, -90, 0]) spine_color();
else if (part == "spine_ink") translate([book_thickness, 0, 0]) rotate([0, -90, 0]) spine_ink();
else if (part == "pages") translate([-pages_x[0], -pages_y[0], -pages_z[0]]) pages();
else if (part == "clamp") cord_bar_print();
else if (part == "holder")
{
    echo("Print the holder in PETG, PLA gets soft with the heat of the strip");
    holder();
}
