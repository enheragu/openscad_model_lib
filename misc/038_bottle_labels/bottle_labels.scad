// Labels for the soap bottles of the kitchen sink, printed flat in two colors.
//
// The front face is printed on the bed: it gets the texture of the plate, and frame, text and icon
// are inlaid in it, flush. They are a separate part (`ink`), ink_depth deep, and the rest of the
// label is the `base`. Load both STLs at once as one object with two parts, give each one its
// filament, and slice it with the printer profile for manual filament changes (the one used for
// 030_nfc_keyring). With an ink of two layers there are only two changes in the whole plate:
// to the ink in the first layer, and back to the base in the second one.
//
// Everything is sized for a 0.4 mm nozzle: lines of ink at least min_ink wide, and gaps of the base
// between them at least min_gap. That is why the font is a slab serif with even strokes and the
// icons are solid. `part = "check"` marks what is narrower, to check new texts or icons.
//
// The labels are thin enough to be bent around the bottle. See the README to give them the shape
// of the bottle with hot water, so that they do not try to get flat once glued.
//
// Axes: X along the label, Y up, as seen from the front. The parts are exported upside down,
// mirrored, with the front face at Z = 0.

/** [Labels] **/
// Label to show or export
label = "all"; // [all, hand_soap, dish_hand, dish_glove]
// assembly: front face up, in color. base and ink: the two parts, as printed. check: thin parts of the ink in red, narrow gaps in blue
part = "assembly"; // [assembly, base, ink, check]

// Name, two lines of text and icon (dispenser, hand or glove) of each label
labels = [
    ["hand_soap",  ["Jabón de", "Manos"],  "dispenser"],
    ["dish_hand",  ["Fregar a", "Mano"],   "hand"],
    ["dish_glove", ["Fregar a", "Guante"], "glove"],
];
// Length and height of all the labels. Made for bottles of 74-75 mm
label_size = [60, 30];
// Radius of the corners, which are cut inwards
corner_radius = 5;

/** [Thickness] **/
thickness = 0.8;
// How deep the ink goes from the front face. Use a multiple of the layer height
ink_depth = 0.4;

/** [Drawing] **/
// From the edge of the label to the outer side of the frame
frame_inset = 2.2;
frame_width = 0.8;
font = "Roboto Slab:style=Bold";
// Height of the capitals, and between the baselines of the two lines
cap_height = 5.5;
line_spacing = 8.5;
// Height of the capitals for a text size of 1. Measure it again if the font changes
cap_ratio = 0.987;
icon_height = 13;
// Width kept for the icon at the right end
icon_slot = 14;
// Between the frame and text or icon
padding = 2.5;

/** [Printing limits] **/
// Narrowest line of ink and narrowest gap of the base between two lines, for part = "check"
min_ink = 0.5;
min_gap = 0.5;
// Colors of the views
base_color = "#6B7B3A";
ink_color = "#1E1E1E";

// Between the labels when several are shown or exported together
spacing = 5;

$fn = 64;

function find_label(name) = labels[search([name], labels)[0]];
function scaled(points, k) = [for (p = points) p*k];

/* Drawing, in 2D */

// Line along the border of the children, centered on it
module ring(width)
{
    difference()
    {
        offset(delta = width/2) children();
        offset(delta = -width/2) children();
    }
}

module segment(a, b, width)
{
    hull()
    {
        translate(a) circle(d = width);
        translate(b) circle(d = width);
    }
}

// Rectangle with its corners cut inwards by circles
module label_shape()
{
    difference()
    {
        square(label_size, center = true);
        for (x = [-1, 1], y = [-1, 1])
            translate([x*label_size[0]/2, y*label_size[1]/2]) circle(r = corner_radius);
    }
}

// Icons are solid, centered, icon_height high. Gaps and details are cut with lines of detail_width
detail_width = 0.55;

// Soap dispenser, drawn on a grid where it is 575 high
module dispenser_icon()
{
    k = icon_height/575;
    translate([-175*k, -287.5*k])
    {
        // Body with round shoulders
        hull()
        {
            for (x = [40, 310]) translate([x, 40]*k) circle(r = 40*k);
            for (x = [110, 240]) translate([x, 250]*k) circle(r = 110*k);
        }
        // Collar, apart from the body, stem and nozzle
        translate([110, 360 + detail_width/k]*k) square([130*k, (100 - detail_width/k)*k]);
        translate([160, 455]*k) square([30*k, 85*k]);
        hull() for (x = [80, 250]) translate([x, 555]*k) circle(r = 18*k);
        hull() { translate([80, 555]*k) circle(r = 18*k); translate([62, 512]*k) circle(r = 16*k); }
    }
}

// Hand with soap bubbles, drawn on a grid where it is 560 high
hand_outline = [[0, 195], [145, 263], [230, 262], [285, 253], [315, 243], [337, 228], [352, 208],
                [361, 186], [585, 187], [594, 176], [589, 158], [575, 148], [385, 40], [5, 0]];
// Center and radius of each bubble
hand_bubbles = [[[505, 485], 75], [[330, 395], 62], [[470, 305], 52]];

module hand_icon()
{
    k = icon_height/560;
    translate([-297*k, -280*k])
    {
        difference()
        {
            polygon(scaled(hand_outline, k));
            // Thumb
            segment([200, 172]*k, [380, 167]*k, detail_width);
        }
        for (b = hand_bubbles) translate(b[0]*k) ring(detail_width) circle(r = b[1]*k);
    }
}

// Rubber glove, drawn on a grid where it is 100 high
module glove_icon()
{
    k = icon_height/100;
    scale(k) translate([-8.25, -48])
    {
        // Cuff, apart from the hand
        polygon([[-29, 0], [29, 0], [27, 19], [-27, 19]]);
        // Palm, fingers 8.5 wide with gaps of 7.3, and thumb
        hull() for (x = [-19, 19], y = [35, 58]) translate([x, y]) circle(r = 9);
        for (f = [[-23.75, 86], [-7.92, 96], [7.92, 93], [23.75, 82]])
            hull()
            {
                translate([f[0], 60]) circle(r = 4.25);
                translate([f[0], f[1] - 4.25]) circle(r = 4.25);
            }
        hull() { translate([26, 40]) circle(r = 5.5); translate([41, 56]) circle(r = 5.5); }
    }
}

module icon(name)
{
    if (name == "dispenser") dispenser_icon();
    else if (name == "hand") hand_icon();
    else glove_icon();
}

// Everything that goes in the color of the ink, centered
module drawing(entry)
{
    ring(frame_width) offset(delta = -frame_inset - frame_width/2) label_shape();

    inner_x = label_size[0]/2 - frame_inset - frame_width - padding;

    // Two lines, left aligned, centered in height from the top of the capitals to the last baseline
    lines = entry[1];
    first = (cap_height + (len(lines) - 1)*line_spacing)/2 - cap_height;
    for (i = [0 : len(lines) - 1])
        translate([-inner_x, first - i*line_spacing])
            text(lines[i], size = cap_height/cap_ratio, font = font);

    translate([inner_x - icon_slot/2, 0]) icon(entry[2]);
}

/* Parts, as printed: front face down at Z = 0, mirrored so that it reads right from below */

module ink(entry)
{
    linear_extrude(ink_depth) mirror([1, 0]) drawing(entry);
}

module base(entry)
{
    difference()
    {
        linear_extrude(thickness) mirror([1, 0]) label_shape();
        // The ink fills this hole exactly, both parts touch but do not overlap
        translate([0, 0, -1]) linear_extrude(1 + ink_depth) mirror([1, 0]) drawing(entry);
    }
}

// Front face up, as it is seen on the bottle
module assembly(entry)
{
    translate([0, 0, thickness]) rotate([0, 180, 0])
    {
        color(base_color) base(entry);
        // A bit thicker, so that its color is drawn on the front face
        color(ink_color) translate([0, 0, -0.01]) linear_extrude(ink_depth + 0.01) mirror([1, 0]) drawing(entry);
    }
}

// Front face up: what a line of min_ink would not fill in red, gaps narrower than min_gap in blue.
// Small marks at inner corners and at the tips of shapes are normal
module check(entry)
{
    color(base_color) linear_extrude(0.1) label_shape();
    color(ink_color) linear_extrude(0.2) drawing(entry);
    color("red") linear_extrude(0.3) difference()
    {
        drawing(entry);
        offset(r = min_ink/2) offset(delta = -min_ink/2) drawing(entry);
    }
    color("blue") linear_extrude(0.3) intersection()
    {
        difference() { offset(delta = -min_gap/2) offset(r = min_gap/2) drawing(entry); drawing(entry); }
        label_shape();
    }
}

/* Selection */

shown = label == "all" ? labels : [find_label(label)];
for (i = [0 : len(shown) - 1])
    translate([0, -i*(label_size[1] + spacing)])
    {
        echo(str(shown[i][0], ": ", label_size[0], " x ", label_size[1], " x ", thickness, " mm"));
        if (part == "base") base(shown[i]);
        else if (part == "ink") ink(shown[i]);
        else if (part == "check") check(shown[i]);
        else assembly(shown[i]);
    }
