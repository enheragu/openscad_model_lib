// Lamp that looks like a hardcover book, with an NFC tag in the spine to open its digital version.
// The light comes out of the pages and of the title, both in the spine and in the front cover.
//
// Covers and spine are printed flat, with the outer face on the bed and a filament change at
// color_height: first the color of the book and then white. Letters go through the colored part, so
// that only a thin white layer is left there. The white side also reflects the light inside.
//
// Pages are a white box with thin walls. Covers and spine are glued together, and the pages slide
// into them and are held by two small ridges, so that the LED strip can be reached.
// The strip is wound around a column inside the pages: one side points to the spine and the other
// one to the pages.
//
// PRINT THE HOLDER IN PETG, NOT IN PLA: the strip is glued to it, and PLA gets soft at 55-60 C.
//
// Axes: X from the spine (0) to the pages, Y from bottom to top, Z from the back cover (0) to the
// front one.

use <./../../utils/led_strip_holder.scad>

/** [Book] **/
book = "skinner"; // [skinner, fine, custom]

/** [Custom book] **/
// Width, height and thickness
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
// Distance from the bottom of the book to the center of the tag
nfc_height = 23;

/** [LED strip and cable] **/
// Maximum width of the strip
strip_width = 10;
// Laps of the strip around the column
laps = 2;
cable_diam = 4;

/** [Covers] **/
// Colored part of covers and spine. Change the filament to white at this height
color_height = 1.6;
// White part of covers and spine, it is the one that the light of the letters goes through
white_height = 0.8;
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

/** [Other] **/
part = "assembly"; // [assembly, exploded, back, front, spine, pages, holder]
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

cover = color_height + white_height;
// Frame in the inner side of the spine: covers are glued to its long sides
rim_height = 6;
rim_width = 2;
// The box of the pages
pages_x = [cover + rim_height + tolerance, book_width - square_width];
pages_y = [square_width, book_height - square_width];
pages_z = [cover + tolerance/2, book_thickness - cover - tolerance/2];
// The bottom wall is thicker, as it holds the rail
bottom_wall = 2;
holder_height = book_height - 20;
holder_depth = led_min_depth(strip_width, laps);
foot_z = (book_thickness - holder_depth)/2;
holder_x = (cover + pages_x[1] - page_wall)/2;

echo(str("LED strip: ", round(led_strip_length(holder_height, laps)), " mm"));
echo(str("Covers and spine: change the filament to white at ", color_height, " mm"));
assert(foot_z > pages_z[0] + page_floor, "The book is too thin for that strip");
assert(page_roughness < page_wall/2, "There would be holes between the pages");


module lines(text_lines, size, spacing)
{
    n = len(text_lines);
    for (i = [0:n-1])
        translate([0, ((n-1)/2 - i)*spacing])
            offset(delta = text_offset)
            text(text_lines[i], size = size, font = font, halign = "center", valign = "baseline");
}

/* Spine */

// Letters and lines that let the light out. X is Z of the book, as seen from outside
module spine_art_2d()
{
    margin = 8;
    line = 1.2;
    author_y = book_height - 25;
    bottom = nfc_height + nfc_diameter/2 + 6;

    for (y = [bottom, bottom + 2.6, author_y - 10, book_height - 12])
        translate([margin, y]) square([book_thickness - 2*margin, line]);

    translate([book_thickness/2, author_y - info[4]/2 + 1]) lines(info[3], info[4], 8);

    translate([book_thickness/2, (bottom + 3 + author_y - 10)/2]) rotate([0, 0, -90])
        translate([0, -info[2]*0.4]) lines(info[1], info[2], info[2]*1.8);
}

// Places a 2D drawing in the outer face of the spine, with the given depth
module on_spine(depth)
{
    translate([depth, 0, 0]) rotate([0, -90, 0]) linear_extrude(depth + epsilon) children();
}

module spine()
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
        // The white part is narrower: the colored one of the covers takes its place, so that no white
        // can be seen from outside
        for (z = [-epsilon, book_thickness - color_height - 0.1])
            translate([color_height, -epsilon, z])
                cube([cover, book_height + 2*epsilon, color_height + 0.1 + epsilon]);
        on_spine(color_height) spine_art_2d();
        on_spine(0.6) translate([book_thickness/2, nfc_height]) nfc_mark_2d();
    }

    // Frame, with notches for the teeth of the covers
    difference()
    {
        translate([cover - epsilon, 0, 0]) rotate([90, 0, 90]) linear_extrude(rim_height + epsilon) difference()
        {
            translate([pages_y[0], z[0]]) square([pages_y[1] - pages_y[0], z[1] - z[0]]);
            translate([pages_y[0] + end_wall, z[0] + rim_width])
                square([pages_y[1] - pages_y[0] - 2*end_wall, z[1] - z[0] - 2*rim_width]);
        }
        for (y = teeth_y)
            translate([cover + rim_height - tooth[0] - tolerance, y - tooth[1]/2 - 0.1, 0])
                cube([rim_height, tooth[1] + 0.2, book_thickness]);
    }

    // Headband
    translate([cover + 1, pages_y[1], z[0]]) cylinder(d = 2.4, h = z[1] - z[0], $fn = 24);

    // Ring for the NFC tag
    translate([cover - epsilon, nfc_height, book_thickness/2]) rotate([0, 90, 0]) difference()
    {
        cylinder(d = nfc_diameter + 2*tolerance + 2.4, h = nfc_thickness + epsilon);
        translate([0, 0, -epsilon]) cylinder(d = nfc_diameter + 2*tolerance, h = nfc_thickness + 4*epsilon);
    }
}

module nfc_mark_2d()
{
    resize([14, 0], auto = true) import(nfc_svg_path, center = true);
}

/* Covers */

// They get into the frame of the spine, to place the covers when they are glued
tooth = [3, 12, 1.6];
teeth_y = [0.2, 0.8]*book_height;

// Plate with the outer face on Z = 0
module cover_plate()
{
    start = color_height + 0.05;
    length = book_width - start;
    difference()
    {
        translate([start, 0, 0]) hull()
        {
            translate([0, 0, chamfer]) cube([length, book_height, cover - chamfer]);
            translate([0, chamfer, 0]) cube([length - chamfer, book_height - 2*chamfer, cover]);
        }
        // Space for the white part of the spine
        translate([0, -epsilon, color_height]) cube([cover + 0.05, book_height + 2*epsilon, cover]);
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

module front_art_2d()
{
    center = (cover + 8 + hinge_width/2 + book_width)/2;
    translate([center, book_height*0.68]) lines(info[5], info[6], info[6]*1.8);
    translate([center, 26]) lines([info[7]], info[8], 0);
    translate([center - 15, 44]) square([30, 1.2]);
}

module front_cover()
{
    difference()
    {
        translate([0, 0, book_thickness]) mirror([0, 0, 1]) cover_plate();
        translate([0, 0, book_thickness - color_height]) linear_extrude(color_height + epsilon) front_art_2d();
    }
    // Ridges that keep the pages in place
    for (y = [1/3, 2/3]*book_height)
        translate([pages_x[1] + tolerance, y + 12, book_thickness - cover]) rotate([90, 0, 0])
            linear_extrude(24) polygon([[0, 0.1], [0, -0.6], [0.6, -0.6], [1.6, 0.1]]);
}

/* Pages */

module pages()
{
    steps = floor((pages_z[1] - pages_z[0])/page_step);
    top = pages_z[1];
    // Different for each side
    rough = [for (side = [0:2]) rands(0, page_roughness, steps, 10 + side)];

    difference()
    {
        union()
        {
            for (i = [0:steps-1])
            {
                z = pages_z[0] + i*page_step;
                // First and last pages are complete, as they touch the covers
                edge = i == 0 || i >= steps - 2;
                r = [for (side = [0:2]) edge ? 0 : rough[side][i]];
                height = i == steps - 1 ? top - z : page_step + 0.01;
                translate([0, 0, z]) linear_extrude(height) difference()
                {
                    translate([pages_x[0], pages_y[0] + r[0]])
                        square([pages_x[1] - r[1] - pages_x[0], pages_y[1] - r[2] - pages_y[0] - r[0]]);
                    translate([pages_x[0] - epsilon, pages_y[0] + bottom_wall])
                        square([pages_x[1] - r[1] - page_wall - pages_x[0] + epsilon,
                                pages_y[1] - r[2] - page_wall - pages_y[0] - bottom_wall]);
                }
            }

            translate([pages_x[0], pages_y[0] + 1, pages_z[0]])
                cube([pages_x[1] - pages_x[0] - 0.5, pages_y[1] - pages_y[0] - 1.5, page_floor]);
            // Makes the open side more rigid
            translate([pages_x[0], pages_y[0] + 1, pages_z[0]])
                cube([1.6, pages_y[1] - pages_y[0] - 1.5, page_floor + 3]);

            pages_tongues();
            if (gusset_depth > 0) pages_gussets();

            // Reinforces the slot of the cable
            translate([pages_x[1] - page_roughness - 2, pages_y[0] + 1, pages_z[0]])
                cube([1.6, 16, top - pages_z[0]]);
        }

        // Slot for the cable, open so that the plug does not need to fit
        slot = cable_diam + 0.5;
        translate([pages_x[1] - 5, pages_y[0] + bottom_wall + 7, top - slot/2 - 2]) rotate([0, 90, 0])
        {
            cylinder(d = slot, h = 10);
            translate([-20, -slot/2, 0]) cube([20, slot, 10]);
        }
    }

    translate([holder_x, pages_y[0] + bottom_wall, pages_z[0] + page_floor - epsilon])
        led_holder_rail(foot_z - pages_z[0] - page_floor + epsilon, holder_depth);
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
    // Wall opposite to the spine. The first one is over the slot of the cable
    for (y = [pages_y[0] + gusset_spacing + 4 : gusset_spacing : pages_y[1] - gusset_spacing/3])
        translate([pages_x[1] - root, y, 0]) gusset();
    // Upper wall
    for (x = [pages_x[0] + gusset_spacing : gusset_spacing : pages_x[1] - gusset_spacing/3])
        translate([x, pages_y[1] - root, 0]) rotate([0, 0, 90]) gusset();
}

// They get into the frame of the spine, so that the pages are centered and there are no gaps
module pages_tongues()
{
    z = [cover + rim_width + 0.5, book_thickness - cover - rim_width - 0.5];
    length = rim_height - 2;
    inner = 1.4 + tolerance;

    for (y = [pages_y[0] + inner, pages_y[1] - inner - 1.2])
        translate([pages_x[0], y + 1.2, 0]) rotate([90, 0, 0]) linear_extrude(1.2)
            polygon([[8, pages_z[0]], [0, pages_z[0]], [0, z[0]], [-length, z[0] + length], [-length, z[1]], [8, z[1]]]);
    // Joins the upper one to its wall
    translate([pages_x[0], pages_y[1] - inner - 1.2, pages_z[0]])
        cube([8, inner + 1.2 - page_roughness - 0.1, z[1] - pages_z[0]]);
}

/* LED strip */

// Printed flat, as it is. IN PETG, see the note at the beginning
module holder()
{
    led_strip_holder(holder_height, holder_depth, holder_depth, strip_width, laps);
}

module holder_in_place()
{
    translate([holder_x, pages_y[0] + bottom_wall + 0.15, foot_z]) holder();
}

/* Views */

// Shows the two colors of a part. Arguments are the limits of the colored side
module two_colors(origin, size)
{
    color(info[9]) intersection() { children(); translate(origin) cube(size); }
    color("WhiteSmoke") difference() { children(); translate(origin) cube(size); }
}

module assembly(gap = 0)
{
    big = 2*book_height;
    // A bit less than the real one, so that the white of the letters is properly drawn
    shown = color_height - 0.02;
    translate([0, 0, -gap]) two_colors([-1, -1, -1], [big, big, 1 + shown]) back_cover();
    translate([0, 0, gap*1.6]) two_colors([-1, -1, book_thickness - shown], [big, big, big]) front_cover();
    translate([-gap, 0, 0]) two_colors([-1, -1, -1], [1 + shown, big, big]) spine();
    color("Ivory") pages();
    color("White") translate([0, 0, gap*0.9]) holder_in_place();
}

if (part == "assembly") assembly();
else if (part == "exploded") assembly(45);
else if (part == "back") translate([-color_height, 0, 0]) back_cover();
else if (part == "front") translate([book_width, 0, book_thickness]) rotate([0, 180, 0]) front_cover();
else if (part == "spine") translate([book_thickness, 0, 0]) rotate([0, -90, 0]) spine();
else if (part == "pages") translate([-pages_x[0], -pages_y[0], -pages_z[0]]) pages();
else if (part == "holder")
{
    echo("Print the holder in PETG, PLA gets soft with the heat of the strip");
    holder();
}
