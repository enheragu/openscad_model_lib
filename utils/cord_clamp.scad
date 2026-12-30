// Exit for the cable of a lamp, with a clamp on the inside (strain relief), and the screw that closes the
// lamp. If somebody pulls from the cable, the clamp holds its sheath and the connections do not notice it.
//
// From outside there is only a round hole of the size of the cable. Inside, the cable lies on a block
// with two ridges, and a bar with another one between them is screwed on top, with two M2.5x8 pan
// head screws that go directly into the plastic. Screws are at both sides of the cable, they never
// touch it.
//
// For a round cable with double insulation, 2 x 0.75 mm2 (H03VV-F), from 5.7 to 6.8 mm of diameter.
// Flat cables and single wires are not held.
//
// Load it with use <>. The outer face is X = 0, the lamp is in X > 0, and the cable goes along X. The bar
// is on Z+, and the block has to be printed with Z up.

// Only to draw it, any from 5.7 to 6.8 fits
cord_d = 6.2;
cord_hole = 7;
// Rounding of the outer edge of the hole
cord_rounding = 1.2;
// Thickness around the hole
cord_wall = 3;
// From the outer face to the end of the block
cord_length = 10;
// From the cable to each screw
cord_screw = 6;
cord_width = 17.8;
// Upper face of the block, from the center of the cable
cord_top = 2.5;
// Ridges. The ones of the block are at both ends, and the one of the bar between them
cord_ridge = 1;
cord_bar_ridge = 1;
cord_bar = 3;
// Gap between the bar and the outer wall, and at both ends of the bar
cord_gap = 0.3;
cord_side_gap = 0.4;
cord_pilot = 2.1;
cord_epsilon = 0.1;
// Countersunk M3 that closes the lamp
m3_hole = 3.4;
m3_head = 6.4;

$fn = 48;

function cord_depth() = cord_length;
function cord_block_width() = cord_width;
// Over the center of the cable
function cord_block_top() = cord_hole/2 + 3;

// Where the heads of the screws touch the bar
function cord_screw_x() = (cord_wall + cord_length)/2;
function cord_screw_y() = cord_screw;
function cord_screw_z() = cord_top + cord_bar;

// below: from the center of the cable to the lower face of the block. start: where the block begins, if
// the outer face is irregular
module cord_block(below, start = 0)
{
    translate([start, -cord_width/2, -below]) cube([cord_wall - start, cord_width, below + cord_block_top()]);
    translate([start, -cord_width/2, -below]) cube([cord_length - start, cord_width, below + cord_top]);
}

// To be cut from the block and from the wall
module cord_cut()
{
    r = cord_hole/2;
    rotate([0, 90, 0]) translate([0, 0, -5]) cylinder(r = r, h = cord_wall + 5 + cord_epsilon);
    // Rounded edge
    rotate([0, 90, 0]) rotate_extrude() difference()
    {
        translate([0, -cord_epsilon]) square([r + cord_rounding, cord_rounding + cord_epsilon]);
        translate([r + cord_rounding, cord_rounding]) circle(cord_rounding);
    }
    // Channel, with the ridges left
    difference()
    {
        translate([cord_wall, 0, 0]) rotate([0, 90, 0]) cylinder(r = r, h = cord_length);
        for (x = [cord_wall + 1, cord_length - 1]) translate([x, 0, -r]) rotate([90, 0, 0])
            linear_extrude(cord_hole, center = true) polygon([[-1, 0], [1, 0], [0.3, cord_ridge], [-0.3, cord_ridge]]);
    }
    translate([cord_wall, -r, 0]) cube([cord_length, cord_hole, cord_top + cord_epsilon]);
    for (y = [-1, 1]*cord_screw) translate([(cord_wall + cord_length)/2, y, cord_top - 7])
        cylinder(d = cord_pilot, h = 7 + cord_epsilon);
}

// The bar, touching the block. With a cable it stays a bit higher
module cord_bar()
{
    size = cord_length - cord_wall - cord_gap;
    center = (cord_wall + cord_length)/2;
    difference()
    {
        union()
        {
            translate([cord_wall + cord_gap, cord_side_gap - cord_width/2, cord_top]) cube([size, cord_width - 2*cord_side_gap, cord_bar]);
            translate([center, 0, cord_top]) rotate([90, 0, 0]) linear_extrude(cord_hole - 1, center = true)
                polygon([[-1.3, cord_epsilon], [1.3, cord_epsilon], [0.4, -cord_bar_ridge], [-0.4, -cord_bar_ridge]]);
        }
        for (y = [-1, 1]*cord_screw) translate([center, y, 0]) cylinder(d = 2.9, h = 20);
    }
}

// As it is printed
module cord_bar_print()
{
    translate([0, 0, cord_top + cord_bar]) rotate([180, 0, 0]) cord_bar();
}

// Countersunk M3 screw along Z, that goes in from Z = 0. To be cut from the part of the head
module m3_countersunk_hole(length)
{
    translate([0, 0, -cord_epsilon]) cylinder(d = m3_hole, h = length + cord_epsilon);
    translate([0, 0, -5]) cylinder(d = m3_head, h = 5 + 0.2);
    translate([0, 0, 0.2 - 0.001]) cylinder(d1 = m3_head, d2 = m3_hole, h = (m3_head - m3_hole)/2);
}

// Only to draw it
module m25_screw(length = 8)
{
    color("Silver")
    {
        cylinder(d = 2.5, h = length);
        translate([0, 0, -1.6]) cylinder(d1 = 3.6, d2 = 5, h = 1.6);
    }
}

// Only to draw it
module m3_screw(length = 10)
{
    color("Silver") difference()
    {
        union()
        {
            translate([0, 0, 0.2]) cylinder(d1 = 5.8, d2 = 3, h = 1.6);
            cylinder(d = 3, h = length);
            cylinder(d = 5.8, h = 0.2);
        }
        translate([0, 0, -1]) cylinder(d = 2, h = 2.2, $fn = 6);
    }
}

// Test piece: the exit alone
module cord_test()
{
    below = 9;
    translate([0, 0, below]) difference()
    {
        cord_block(below);
        cord_cut();
    }
    translate([16, 0, 0]) cord_bar_print();
}

cord_test();
