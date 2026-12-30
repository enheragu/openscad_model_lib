
/* [Design settings] */
// Number of helix in the spiral
helix = 2;

// Minimum wall thickness (mm)
wall_width = 2; // 0.1

// Inclination of the fingers (degrees)
inclination = 40;

// Diameter of tube used (inside, minimum) (mm)
in_diameter = 35.14; // 0.1

// Diameter of the insertion in the tube (mm)
insertion_diameter = 40;

// external diameter of the tube
ext_diameter = 45.5;

// insertion on the edges
insertion = 28;

// Height inside the tube (mm)
in_height = 125;

// Axis diameter to fix the helix
axis_diam = 2.4;

// Height of the dispensation cone (mm)
cone_height = 60;

// Upper diam of dispensation cone (mm)
cone_diam = 80;

/* [Screw settings] */
        
M_3 = 3;
M_3_head = 5;


/* [Printer settings] */
// Printer tolerance. Printers are not perfect, pieces need a bit of margin to fit. (mm)
tolerance = 0.4;

// tolerance in degrees to fit screw parts (deg)
tolerance_deg = 1; // 0.1

/* [Gearbox settings] */
// Two planetary stages in line, between the tube and the motor base. Each stage reduces 1 + ring/sun = 5, 25:1 in total

gear_module = 0.8;

// High pressure angle, so gears of 12 teeth have no undercut (degrees)
gear_pressure_angle = 25;

sun_teeth = 12;
planet_teeth = 18;
// It has to be sun_teeth + 2*planet_teeth
ring_teeth = 48;

// Play in the teeth: how much thinner the teeth of suns and planets are, and how much wider the gaps of the ring (mm)
gear_play = 0.15; // 0.05

// Length of the M3 screws, that are also the axes of the planets. They are countersunk, so it includes the head (mm)
gear_screw = 10;

/* [Other] */

export = "A"; //[L:Lid, H:Helix, M:Motor base,A:Assembly, C:Dispensation Cone, S: Dispensation Slide, GA:Gearbox Assembly, GH:Gearbox Housing, GM:Gearbox Motor Sun, GW:Gearbox Planet, G1:Gearbox Carrier 1, G2:Gearbox Carrier 2, N:None]

// $fn resolution
fn = 180;

// pi :)
pi = 3.1415;

// Small cuantity to ensure cutting though
epsilon = 0.1;


module spiral_finger(hole_diameter, hole_height, wall, n_finger)
{
    // Circunference * tan(inclination)
    height_per_turn = 2 * pi * (hole_diameter/2) * tan(inclination);
    num_turns = hole_height / height_per_turn;
    twist_angle = num_turns * 360;

    linear_extrude(height = hole_height, convexity = 10, twist = -twist_angle, $fn = fn)
    translate([-wall/2,-wall/2])
    square([hole_diameter/2, wall*2]);
}

module spiral_fingers(hole_diameter, hole_height, wall, n_finger)
{
    union()
    {
        for(x = [0:n_finger])
        {
            angle = (360/n_finger) * x;
            // echo("x: ", x, "; angle: " , angle);
            rotate([0,0,angle])
            spiral_finger(hole_diameter, hole_height, wall, n_finger);
        }
    }
}


module cat_feeder_helix(height)
{
    difference() 
    {
        union() 
        {
            cylinder(h = height, d = axis_diam + wall_width*2 + tolerance, $fn = fn);
            cylinder(h = wall_width, d = in_diameter, $fn = fn);
            spiral_fingers(in_diameter, height, wall_width, helix);

            difference() 
            {
                cylinder(h = insertion, d = insertion_diameter-tolerance*2, $fn=fn);
                translate(v = [0,0,wall_width]) 
                cylinder(h = insertion, d = insertion_diameter-tolerance*2-wall_width*2, $fn=fn);
            }
        }
        translate(v = [0,0,-epsilon]) 
        intersection()
        {
            motor_fix_diam = 5 + tolerance;
            motor_fix_heigth = 30 + epsilon;
            motor_fix_side = 3 + tolerance;
            motor_slot = 10;

            cylinder(h = motor_slot-tolerance*2 + epsilon*2, d = motor_fix_diam, $fn = fn);
            translate([0,0,(motor_slot-tolerance*2 + epsilon*2)/2])
            cube(size = [motor_fix_diam, motor_fix_side, motor_slot-tolerance*2 + epsilon*2], center = true);
        }
        cylinder(h = height+epsilon, d = axis_diam + tolerance, $fn = fn);
    }
}

module cat_feeder_outer_lid() 
{
    difference() 
    {
        cylinder(h = insertion, d = insertion_diameter-tolerance, $fn=fn);
        translate(v = [0,0,wall_width]) 
        cylinder(h = insertion, d = insertion_diameter-tolerance-wall_width*2, $fn=fn);
        translate(v = [0,0,-epsilon]) 
        cylinder(h = wall_width+epsilon*2, d = axis_diam + tolerance, $fn = fn);
    

        // arc
        translate(v = [0,0,-epsilon]) 
        difference() 
        {
            cylinder(h = wall_width+epsilon*2, d = in_diameter, $fn = fn);
            translate(v = [0,0,-epsilon]) 
            cylinder(h = wall_width+epsilon*4, d = axis_diam + tolerance + wall_width*2, $fn = fn);

            rotate([0,0,360/2])
            translate(v = [-in_diameter/2,0,-epsilon]) 
            cube([in_diameter, in_diameter, wall_width+epsilon*4]);

            rotate([0,0,-360/2])
            translate(v = [-in_diameter/2,0,-epsilon]) 
            cube([in_diameter, in_diameter, wall_width+epsilon*4]);
        }
    }
}



module cat_feeder_motor_lid() 
{
    external_motor_diam = 28.2 + tolerance*2;
    motor_hole = 9 + tolerance*2;
    motor_height = 19.3;
    base_h = motor_height + wall_width;
    lid_h = 3;

    //distance between motor axis and motor center
    motor_axis_to_center = 12.5;

    motor_fix_diam = 7 + tolerance*2;
    motor_fix_h = 1.5 + tolerance;
    
    external_diam = ext_diameter+wall_width*2+tolerance*2;

    // Hole for the motor cables and extra
    hole_side = 19;
    // Outer tube part
    union()
    {
        translate(v = [0,0,-tolerance-epsilon]) 
        difference() 
        {
            cylinder(h = wall_width*8+epsilon, d = external_diam, $fn=fn);
            translate(v = [0,0,-epsilon]) 
            cylinder(h = wall_width*8+epsilon*3, d = ext_diameter, $fn=fn);
            translate(v = [0, -hole_side/2, -epsilon]) 
            cube(size = [hole_side*10, hole_side, motor_height+epsilon]);
        }

        // Motor part
        translate(v = [0,0,-base_h-tolerance]) 
        difference() 
        {
            cylinder(h = base_h, d = external_diam, $fn = fn);
            // // motor hole
            // rotate([0,0,90])
            union()
            {
                translate(v = [motor_axis_to_center - (motor_hole-tolerance*2)/2, 0, wall_width]) 
                cylinder(h = motor_height+epsilon, d = external_motor_diam, $fn = fn);

                // Lid screw holes
                lid_screw_trans_y = 31/2 + M_3/2;
                translate(v = [motor_axis_to_center - (motor_hole-tolerance*2)/2, lid_screw_trans_y, wall_width]) 
                union() 
                {
                    cylinder(h = base_h + epsilon*2, d = M_3, $fn = fn);
                    translate(v = [0,0,base_h-wall_width-motor_fix_h]) 
                    cylinder(h = motor_fix_h + epsilon, d = motor_fix_diam, $fn = fn);
                }

                translate(v = [motor_axis_to_center - (motor_hole-tolerance*2)/2, -lid_screw_trans_y, wall_width]) 
                union() 
                {
                    cylinder(h = base_h + epsilon*2, d = M_3, $fn = fn);
                    translate(v = [0,0,base_h-wall_width-motor_fix_h]) 
                    cylinder(h = motor_fix_h + epsilon, d = motor_fix_diam, $fn = fn);
                }
            
                translate(v = [motor_axis_to_center - (motor_hole-tolerance*2)/2,0, base_h - motor_fix_h/2 + epsilon]) 
                cube(size = [motor_fix_diam, lid_screw_trans_y*2, motor_fix_h + epsilon], center = true);

                translate(v = [0, -hole_side/2, wall_width]) 
                cube(size = [hole_side*10, hole_side, motor_height+epsilon]);
            }
        }
    }
}


module empty_cylinder(h, d_ext, d_int, wall_width = 0)
{
   difference() 
    {
        cylinder(h = h, d = d_ext, $fn=fn);
        translate(v = [0,0,-epsilon+wall_width]) 
        cylinder(h = h+epsilon*2, d = d_int, $fn=fn);
    } 
}

module chamfered_cone(h, d1, d2)
{
    internal_diam = insertion_diameter-tolerance-wall_width*2;
    difference() 
    {
        cylinder(h = h, d1 = d1, d2 = d2, $fn = fn);
        translate(v = [d1+(d2-d1)*0.6,0,d2/2]) 
        cube([d2,d2,d2], center=true);

        d1_inside = d1-wall_width*1.5-tolerance*2;
        d2_inside = d2-wall_width*1.5-tolerance*2;
        translate(v = [0,0,-epsilon]) 
        difference() 
        {
            cylinder(h = h+epsilon*2, d1 = internal_diam, d2 = d2_inside, $fn = fn);
            translate(v = [d1_inside+(d2_inside-d1_inside)*0.6,0,d2_inside/2]) 
            cube([d2_inside,d2_inside,d2_inside], center=true);
        }
    }
}

module elbow(innerDiam, outerDiam, bendRadius, angle = 45)
{
    translate(v = [0,bendRadius,0]) 
    rotate([90,0,-90])
    intersection()
    {
        rotate_extrude(angle = angle, $fn = fn)
        translate([bendRadius, 0, 0]) 
        difference() 
        {
            circle(d = outerDiam, $fn = fn);
            circle(d = innerDiam, $fn = fn);
        }
        translate([0, 0, -outerDiam/2]) 
        cube([bendRadius + outerDiam/2, bendRadius + outerDiam/2, outerDiam]);
    }
}


module cat_feeder_dispensation_cone()
{
    external_diam = ext_diameter+wall_width*2+tolerance*3;
    external_insertion_height = wall_width*8;
    internal_diam = insertion_diameter-tolerance-wall_width*2;
    
    difference() 
    {
        union() 
        {
            translate(v = [0,internal_diam-wall_width*2,-insertion-internal_diam/2+epsilon]) 
            rotate([45,0,0])
            union()
            {
                translate(v = [0,0,insertion-external_insertion_height]) 
                empty_cylinder(external_insertion_height, d_ext=external_diam, d_int=ext_diameter);

                translate(v = [0,0,insertion]) 
                empty_cylinder(wall_width, d_ext=external_diam, d_int=internal_diam);

                translate(v = [0,0,insertion+wall_width]) 
                elbow(internal_diam, external_diam, bendRadius = internal_diam, angle = 45);
            }
            chamfered_cone(h = cone_height, d1 = external_diam, d2 = cone_diam); 
        }

        
        // Wall support
        wall_attach_dim = [7, 7];
        wall_small_diam = 4;
        extra = 2;
        hole_width = wall_width*4 + epsilon*4;
        translate(v = [external_diam/2-wall_width,0,cone_height*0.8-max(wall_attach_dim)]) 
        union()
        {
            translate([(hole_width)/2, 0, (wall_small_diam + wall_attach_dim[1] + extra)/2])
            cube([hole_width, wall_small_diam, wall_small_diam + wall_attach_dim[1] + extra], center = true);
        
            translate([(hole_width)/2, 0, (wall_attach_dim[1])/2])
            cube([hole_width, wall_attach_dim[0], wall_attach_dim[1]], center = true);
        }
    }
     

}

module cat_feeder_dispensation_ramp()
{
    internal_diam = insertion_diameter-tolerance-wall_width*2;
    internal_diam_wall = internal_diam-tolerance-wall_width*2;
    empty_cylinder(h=insertion, d_ext=insertion_diameter-tolerance, d_int=in_diameter-tolerance);


    translate(v = [0,0,wall_width]) 
    rotate([0,180,0])
    difference() 
    {
        cylinder(h=wall_width, d1=insertion_diameter-tolerance, d2=in_diameter-tolerance, $fn = fn);
        translate([0,0,-epsilon])
        cylinder(h=wall_width+epsilon*2, d1=insertion_diameter-tolerance-wall_width*2, d2=in_diameter-tolerance-tolerance-wall_width*2, $fn = fn);

        translate(v = [-insertion_diameter/2,0,0]) 
        cube([insertion_diameter,insertion_diameter,insertion_diameter]);
    }

    difference() 
    {
        union()
        {
            difference() 
            {
            
                translate([0,0,-insertion])
                empty_cylinder(h=insertion, d_ext=in_diameter-tolerance, d_int=in_diameter-wall_width*2-tolerance);

                translate([0,0,-insertion*1.5])
                rotate([45,0,0])
                empty_cylinder(h=insertion*2, d_ext=in_diameter-tolerance*2, d_int=0);
            }
            intersection()
            {
                translate([0,0,-insertion])
                empty_cylinder(h=insertion, d_ext=in_diameter-tolerance, d_int=0);

                translate([0,0,-insertion*1.5])
                rotate([45,0,0])
                empty_cylinder(h=insertion*2, d_ext=in_diameter-tolerance*2, d_int=in_diameter-wall_width*2-tolerance*2);
            }
        }
        
        translate([0,0,-insertion-epsilon])
        translate(v = [-in_diameter/2,0,0]) 
        cube([in_diameter,in_diameter,in_diameter]);
    }

    
    
    
    // angle = 40;
    // translate(v = [0,internal_diam*cos(3.1415/180*angle),-internal_diam*cos(3.1415/180*angle)])
    // rotate([angle,0,0])
    // cube([internal_diam*2,internal_diam*2,internal_diam*2],center=true);
}


// ---------------------------------------- Gearbox ----------------------------------------
// Heights are measured from the upper face of the motor base (z = 0) towards the tube.

n_planets = 3;
planet_orbit = gear_module * (sun_teeth + planet_teeth)/2;
gear_gap = 0.2; // Axial play between pieces that turn

// Height of the teeth over and under the pitch circle, relative to the module. A bit shorter than usual, otherwise the tips are thinner than the nozzle
gear_addendum = 0.8;
gear_dedendum = 1.2;
r_ring_tip = gear_module*(ring_teeth/2 - gear_addendum);
r_ring_root = gear_module*(ring_teeth/2 + 1.15);

// Each planet turns directly on a M3 screw. The head of the screw and its nut press the carrier between them, and the rest is the axis
M_3_hole = M_3 + 0.3;
// The planets push these screws in the direction that loosens them, so their holes are tight and the thread bites the plastic
M_3_tight_hole = 2.8;
nut_side = 5.5;
nut_h = 2.4;
// Heights are multiples of the 0.2 mm layers
nut_pocket_h = 2.2;
// Diameter and depth of the countersinks. They are a bit deep, so the heads never stand out
countersink = [6.4, 2];
carrier_h = nut_pocket_h + 1 + countersink[1];
// The nut stands out a bit, so the planet leans on it and not on the carrier
nut_out = nut_h - nut_pocket_h;
// The screw reaches almost to the end of the planet
gear_height = gear_screw - carrier_h - nut_out + 0.6;

z_carrier_1 = 10.6; // Over the motor shaft
z_planet_1 = z_carrier_1 - nut_out - gear_gap - gear_height;
z_planet_2 = z_carrier_1 + carrier_h + gear_gap*2;
z_carrier_2 = z_planet_2 + gear_height + gear_gap + nut_out;
// The last carrier turns between the ring and the end of the tube
z_tube = z_carrier_2 + carrier_h + 0.5;

carrier_2_diam = r_ring_root*2 + 1.4;

// Two more screws fix the last carrier to the base of the helix. Their heads are deeper, so there is room for two nuts inside its cup, or for a lock nut.
// The key goes in the hole for the motor shaft, turned so these nuts are away from the fingers
helix_screw_angles = [80, 280];
helix_head_h = 2;
key_angle = -21;

base_sleeve_h = wall_width*8;
gearbox_ext_diam = ext_diameter + wall_width*2 + tolerance*2;
gearbox_insert_diam = ext_diameter - 0.1;
z_sun = 1.6; // Over the round part of the motor face

function involute(a) = tan(a)*180/PI - a;

// Gear profile. thickness_change is added to the width of the teeth in the pitch circle
module gear_2d(teeth, r_tip, r_root, thickness_change)
{
    r_pitch = gear_module*teeth/2;
    r_base = r_pitch*cos(gear_pressure_angle);
    half_base = (gear_module*PI/2 + thickness_change)/(2*r_pitch)*180/PI + involute(gear_pressure_angle);
    r_start = max(r_base, r_root);
    steps = 8;

    flank = [for (i = [0:steps]) let(r = r_start + (r_tip - r_start)*i/steps)
                [r, half_base - involute(acos(min(1, r_base/r)))]];
    side = concat([[r_root, flank[0][1]]], flank);

    polygon([for (t = [0:teeth-1]) each concat(
        [for (i = [0:len(side)-1]) side[i][0]*[cos(360*t/teeth - side[i][1]), sin(360*t/teeth - side[i][1])]],
        [for (i = [len(side)-1:-1:0]) side[i][0]*[cos(360*t/teeth + side[i][1]), sin(360*t/teeth + side[i][1])]])]);
}

// Suns and planets
module external_gear_2d(teeth)
{
    r_pitch = gear_module*teeth/2;
    // Rounded root
    offset(r = -0.2, $fn = 24) offset(delta = 0.2)
    gear_2d(teeth, r_pitch + gear_module*gear_addendum, r_pitch - gear_module*gear_dedendum, -gear_play);
}

module external_gear(teeth, height)
{
    r_tip = gear_module*(teeth/2 + gear_addendum);
    chamfer = 0.5;
    intersection()
    {
        linear_extrude(height = height, convexity = 10) external_gear_2d(teeth);
        union()
        {
            cylinder(h = chamfer, r1 = r_tip - chamfer, r2 = r_tip, $fn = fn);
            translate([0,0,chamfer - epsilon/10]) cylinder(h = height - chamfer*2 + epsilon/5, r = r_tip + epsilon, $fn = fn);
            translate([0,0,height - chamfer]) cylinder(h = chamfer, r1 = r_tip, r2 = r_tip - chamfer, $fn = fn);
        }
    }
}

// Negative of the ring gear
module ring_gear_2d()
{
    rotate([0,0,180/ring_teeth])
    gear_2d(ring_teeth, r_ring_root, r_ring_tip, gear_play);
}

// Same section as the motor shaft
module double_d(diam, side, height)
{
    intersection()
    {
        cylinder(h = height, d = diam, $fn = fn);
        translate([-diam/2, -side/2, 0]) cube([diam, side, height]);
    }
}

// Slot for a M3 nut, open in z positive. The axis of the nut is x, and its lower face is in x = 0
module nut_slot(height)
{
    width = nut_side + 0.3;
    translate([0, -width/2, -width/cos(30)/2]) cube([nut_h + 0.3, width, height + width/cos(30)/2]);
}

// Hole for a M3 screw that starts in a pocket, open in z = 0 (the printer bed). The shape of the pocket is the child.
// The hole starts with two steps, so its first layers are bridges and it is printed without supports
module screw_hole(pocket_h, height, diam = M_3_hole)
{
    layer = 0.2;
    translate([0,0,-epsilon])
    {
        linear_extrude(height = 0.3 + epsilon) offset(delta = 0.25) children();
        linear_extrude(height = pocket_h + epsilon) children();
        linear_extrude(height = pocket_h + layer + epsilon) intersection()
        {
            children();
            square([20, M_3_hole], center = true);
        }
        linear_extrude(height = pocket_h + layer*2 + epsilon) square(M_3_hole, center = true);
        cylinder(h = height + epsilon*2, d = diam, $fn = 60);
    }
}

// Countersink of 90 degrees for the head of a M3 screw, open in z = 0
module screw_head()
{
    intersection()
    {
        translate([0,0,-epsilon]) cylinder(h = countersink[1] + epsilon, d = countersink[0], $fn = 60);
        translate([0,0,-epsilon]) cylinder(h = countersink[1] + epsilon, r1 = M_3_tight_hole/2 + countersink[1] + epsilon, r2 = M_3_tight_hole/2, $fn = 60);
    }
}

module gearbox_housing()
{
    height = z_tube + base_sleeve_h;
    r_bore = r_ring_root + 0.3;
    z_ring = z_planet_1 - 0.15;
    // A bit wider than the tube, the edge that remains stops it
    r_gap = carrier_2_diam/2 + tolerance;

    // Enters in the cable slot of the motor base, so the gearbox does not turn. It starts higher to leave room for the cable
    key_width = 19 - tolerance*2;
    key_r = gearbox_ext_diam/2 - 0.35;
    key_z = 1.2;

    // Pads with a M3 screw and its nut. The tip enters 2 mm in a hole of the tube, it would touch the helix if it was longer
    pad = [ext_diameter/2 - 1.9 + gear_screw - gearbox_ext_diam/2, 10, 12];
    pad_r = gearbox_ext_diam/2 + pad[0];
    nut_wall = 1.2;

    // Motor screws, as in cat_feeder_motor_lid
    motor_screw = [8, 31/2 + M_3/2];

    difference()
    {
        union()
        {
            // This part enters in the motor base, that is closed around it with a cable tie
            cylinder(h = z_carrier_2 + epsilon/10, d = gearbox_insert_diam, $fn = fn);
            translate([0,0,z_carrier_2]) cylinder(h = z_tube - z_carrier_2, d1 = gearbox_insert_diam, d2 = gearbox_ext_diam, $fn = fn);
            translate([0,0,z_tube - epsilon/10]) cylinder(h = base_sleeve_h + epsilon/10, d = gearbox_ext_diam, $fn = fn);

            intersection()
            {
                translate([gearbox_insert_diam/2 - wall_width, -key_width/2, key_z]) cube([wall_width*4, key_width, base_sleeve_h - key_z]);
                union()
                {
                    translate([0,0,key_z]) cylinder(h = key_r - gearbox_insert_diam/2 + wall_width, r1 = gearbox_insert_diam/2 - wall_width, r2 = key_r, $fn = fn);
                    translate([0,0,key_z + key_r - gearbox_insert_diam/2 + wall_width - epsilon/10]) cylinder(h = base_sleeve_h, r = key_r, $fn = fn);
                }
            }

            for (angle = [90, 270])
            rotate([0,0,angle])
            hull()
            {
                translate([pad_r - pad[0]*2, -pad[1]/2, height - pad[2]]) cube([pad[0]*2, pad[1], pad[2]]);
                translate([pad_r - pad[0]*2, -pad[1]/2, height - pad[2] - pad[0]*2]) cube([0.5, pad[1], pad[2]]);
            }
        }

        // Ring gear, with chamfers in both ends to insert the planets
        translate([0,0,-epsilon]) linear_extrude(height = z_carrier_2 + epsilon*2, convexity = 10) ring_gear_2d();
        translate([0,0,-epsilon]) cylinder(h = z_ring - (r_bore - r_ring_tip) + epsilon*1.1, r = r_bore, $fn = fn);
        translate([0,0,z_ring - (r_bore - r_ring_tip)]) cylinder(h = r_bore - r_ring_tip, r1 = r_bore, r2 = r_ring_tip, $fn = fn);
        translate([0,0,z_carrier_2 - 0.6]) cylinder(h = 0.6 + epsilon, r1 = r_ring_tip, r2 = r_ring_tip + 0.6 + epsilon, $fn = fn);

        translate([0,0,z_carrier_2]) cylinder(h = z_tube - z_carrier_2 + epsilon, r = r_gap, $fn = fn);
        translate([0,0,z_tube]) cylinder(h = height, d = ext_diameter, $fn = fn);

        // Windows next to the end of the tube, so the crumbs fall instead of reaching the gears
        for (angle = [0, 45, 135, 180, 225, 315])
        rotate([0,0,angle])
        translate([r_gap - 1, -4, z_tube - 2.6]) cube([wall_width*5, 8, 2.6]);

        // Room for the heads of the motor screws
        for (side = [-1,1])
        hull()
        {
            translate([motor_screw[0], side*motor_screw[1], -epsilon]) cylinder(h = 3 + epsilon, d = 7.2, $fn = 60);
            translate([motor_screw[0]*2, side*motor_screw[1]*2, -epsilon]) cylinder(h = 3 + epsilon, d = 7.2, $fn = 60);
        }

        // Screws against the tube
        for (angle = [90, 270])
        rotate([0,0,angle])
        translate([0, 0, height - pad[2]/2])
        {
            translate([ext_diameter/2 - 1, 0, 0]) rotate([0,90,0]) cylinder(h = pad[0]*4, d = M_3 + tolerance, $fn = 30);
            translate([ext_diameter/2 + nut_wall, 0, 0]) nut_slot(pad[2]);
            translate([pad_r, 0, 0]) rotate([0,-90,0]) screw_head();
        }
    }
}

// Sun in the motor shaft, that is round in its lower part and flat in the last 6 mm. Tight, so it does not wear with the changes of direction.
// The disc keeps the planets in their place
module gearbox_motor_sun()
{
    disc = [20, z_planet_1 - gear_gap - z_sun];
    z_flat = 4.2;
    flat = 3 + tolerance/2;
    diam = 5 + tolerance*1.5;
    difference()
    {
        union()
        {
            translate([0,0,z_sun]) cylinder(h = disc[1], d = disc[0], $fn = fn);
            translate([0,0,z_sun + 0.5]) external_gear(sun_teeth, z_planet_1 + gear_height - z_sun - 0.5);
        }
        translate([0,0,z_sun - epsilon])
        {
            cylinder(h = z_flat - z_sun + epsilon, d = diam, $fn = fn);
            double_d(5 + tolerance/2, flat, 20);
        }
        // Conical, to print it without supports
        translate([0,0,z_flat - epsilon/10]) cylinder(h = (diam - flat)/2, d1 = diam, d2 = flat, $fn = fn);
    }
}

module gearbox_planet()
{
    difference()
    {
        external_gear(planet_teeth, gear_height);
        translate([0,0,-epsilon]) cylinder(h = gear_height + epsilon*2, d = M_3_hole, $fn = 60);
        for (z = [0, gear_height])
        translate([0,0,z]) mirror([0,0,z > 0 ? 1 : 0])
        translate([0,0,-epsilon]) cylinder(h = 0.4 + epsilon, d1 = M_3_hole + 0.8 + epsilon*2, d2 = M_3_hole, $fn = 60);
    }
}

// Carrier with the screws where the planets turn, that are in the side of the motor (z = 0). Its shape is the child
module gearbox_carrier()
{
    difference()
    {
        linear_extrude(height = carrier_h) children();
        for (i = [0:n_planets-1])
        rotate([0,0,360/n_planets*i])
        translate([planet_orbit,0,0])
        {
            screw_hole(nut_pocket_h, carrier_h, M_3_tight_hole) circle(d = (nut_side + 0.25)/cos(30), $fn = 6);
            translate([0,0,carrier_h]) mirror([0,0,1]) screw_head();
        }
    }
}

// Carrier of the first stage and sun of the second one
module gearbox_carrier_1()
{
    translate([0,0,z_carrier_1])
    {
        gearbox_carrier() hull()
        {
            for (i = [0:n_planets-1])
            rotate([0,0,360/n_planets*i])
            translate([planet_orbit,0]) circle(d = 11, $fn = fn);
        }
        translate([0,0,carrier_h - 0.5]) external_gear(sun_teeth, z_carrier_2 - gear_gap - z_carrier_1 - carrier_h + 0.5);
    }
}

// Carrier of the second stage, fixed to the helix
module gearbox_carrier_2()
{
    translate([0,0,z_carrier_2])
    {
        difference()
        {
            gearbox_carrier() circle(d = carrier_2_diam, $fn = fn);
            for (angle = helix_screw_angles)
            rotate([0,0,angle])
            translate([planet_orbit,0,0])
            {
                translate([0,0,-epsilon]) cylinder(h = 0.3 + epsilon, d = countersink[0] + 0.5, $fn = 60);
                translate([0,0,-epsilon]) cylinder(h = helix_head_h + epsilon*2, d = countersink[0], $fn = 60);
                translate([0,0,helix_head_h]) screw_head();
                translate([0,0,-epsilon]) cylinder(h = carrier_h + epsilon*2, d = M_3_hole, $fn = 60);
            }
        }
        rotate([0,0,key_angle]) translate([0,0,carrier_h - epsilon]) double_d(5, 3, 5 + epsilon);
    }
}

module gearbox_planets(z)
{
    for (i = [0:n_planets-1])
    rotate([0,0,360/n_planets*i])
    translate([planet_orbit,0,z])
    // With an even number of teeth a gap has to look to the sun
    rotate([0,0,180/planet_teeth])
    gearbox_planet();
}

module gearbox_assembly()
{
    color("#D60270") gearbox_motor_sun();
    color("#9DC209") gearbox_planets(z_planet_1);
    color("#9DC209") gearbox_planets(z_planet_2);
    color("#9B4F96") gearbox_carrier_1();
    color("#11C39C") gearbox_carrier_2();
    color("#0038A8", alpha = 0.3) gearbox_housing();
}

separation = 30;
if (export == "L")
{   
    cat_feeder_outer_lid();
}
else if (export == "H")
{   
    cat_feeder_helix(in_height-wall_width-tolerance*2);
}
else if (export == "M")
{   
    cat_feeder_motor_lid();
}
else if (export == "C")
{   
    cat_feeder_dispensation_cone();
}
else if (export == "S")
{   
    cat_feeder_dispensation_ramp();
}
else if (export == "GH")
{
    gearbox_housing();
}
else if (export == "GM")
{
    translate([0,0,-z_sun]) gearbox_motor_sun();
}
else if (export == "GW")
{
    gearbox_planet();
}
else if (export == "G1")
{
    translate([0,0,-z_carrier_1]) gearbox_carrier_1();
}
else if (export == "G2")
{
    translate([0,0,-z_carrier_2]) gearbox_carrier_2();
}
else if (export == "GA")
{
    gearbox_assembly();
}
else if (export == "A")
{    
    color("#D60270")
    translate([0,0,separation+in_height])
    rotate([0,180,0])
    cat_feeder_outer_lid();

    color("#9B4F96")
    cat_feeder_helix(in_height-wall_width-tolerance*2);

    color("#0038A8")
    translate(v = [0,0,-separation]) 
    cat_feeder_motor_lid();


    color("#9DC209")
    translate([0,in_diameter,separation*2.5])
    rotate([-45,0,0])
    cat_feeder_dispensation_ramp();

    color("#11C39C", alpha=1)
    translate([0,in_diameter*2.5,separation*3.8])
    rotate([-90,0,0])
    cat_feeder_dispensation_cone();
}
else
{
}
