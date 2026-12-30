// Dosing spoon for creatine or any other powder. The size of the bowl is computed from the amount,
// given in grams or in ml, for a spoon levelled at the rim.
//
// It is printed upside down, as exported: the rim and the handle are on the bed, so the edge used to
// level is flat, and the inside of the bowl closes at 45 degrees, so it needs no supports.
//
// Axes: as printed, Z up. The bowl is centered on the origin, with the rim at Z = 0, and the handle
// goes to X+.

/** [Amount] **/
// Amount in a levelled spoon
amount = 4;
// Unit of the amount
unit = "g"; // [g, ml]
// Of the loose powder, in g/ml. Only used with grams. It changes with the brand: weigh it
density = 0.6;

/** [Bowl] **/
// Minimum thickness of the walls
wall = 1.6;
// Straight part of the bowl at the rim, relative to its radius. More is a deeper and narrower bowl
straight = 0.15; // [0:0.05:2]
// Petals around the bowl, 0 for a smooth one
petals = 12;
// How much the petals stand out
petal_depth = 1.2;
// Degrees that the petals turn from the rim to the tip
twist = 60;

/** [Handle] **/
// From the edge of the bowl to the end
handle_length = 80;
handle_thickness = 4;
// Width next to the bowl and at the end
neck_width = 9;
end_width = 16;
// Hole to hang it, 0 for none
hole_d = 6;
// Text on the handle, "auto" for the amount, empty for none
label = "auto";
label_size = 6.5;
label_depth = 0.6;

/** [Other] **/
part = "spoon"; // [spoon, view, section, cavity]
// Rounding of the upper edge of the handle
edge = 1;
// Chamfer of the outer edges on the bed
bed_chamfer = 0.4;
// Small quantity to ensure cutting through
epsilon = 0.01;
$fn = 96;

assert(amount > 0 && density > 0, "amount and density have to be positive");

volume = (unit == "g" ? amount/density : amount)*1000;

/** Inside of the bowl for a radius of 1: straight, arc down to 45 degrees, cone, and a flat tip **/
tip = 0.2;
c45 = cos(45);
unit_depth = straight + c45 + (c45 - tip);
unit_volume = PI*(straight + (c45 - pow(c45, 3)/3) + (pow(c45, 3) - pow(tip, 3))/3);
// The circles are polygons, a bit smaller than the real circle
polygon_factor = $fn*sin(360/$fn)/(2*PI);
r = pow(volume/(unit_volume*polygon_factor), 1/3);
depth = unit_depth*r;

echo(str("Volume: ", volume/1000, " ml. Bowl: ", 2*r, " mm wide, ", depth, " mm deep inside"));

inner = concat([[0, 0], [r, 0]],
               [for (a = [0:7.5:45]) [r*cos(a), r*(straight + sin(a))]],
               [[tip*r, depth], [0, depth]]);

/** Outside, parallel to the inside, with the tip rounded. Points [radius, z] from the rim up **/
top_z = depth + wall;
R = r + wall;
cone_top = r*straight + 2*R*c45;                    // z of the tip of the outer cone
flat_r = cone_top - top_z;                          // radius of the cone at the top
tip_r = 0.8*flat_r/tan(22.5);                       // rounding between the cone and the top
tip_c = [flat_r - tip_r*tan(22.5), top_z - tip_r];
outer = concat([[R - bed_chamfer, 0], [R, bed_chamfer]],
               [for (i = [1:3]) [R, bed_chamfer + (max(r*straight, 2*bed_chamfer) - bed_chamfer)*i/3]],
               [for (a = [5:5:45]) [R*cos(a), r*straight + R*sin(a)]],
               [for (a = [45:9:90]) [tip_c[0] + tip_r*cos(a), tip_c[1] + tip_r*sin(a)]]);

module bowl_outside()
{
    // 12 sides for each petal
    n = petals == 0 ? $fn : 12*petals;
    rows = len(outer);
    // Petals are round outwards, and get smaller with the radius
    function petal(a, z) = petals == 0 ? 0 : petal_depth*abs(sin(petals/2*(a + twist*z/top_z)));
    points = concat([for (p = outer, i = [0:n-1])
                        let (a = 360*i/n, q = p[0] + petal(a, p[1])*min(1, p[0]/R)) [q*cos(a), q*sin(a), p[1]]],
                    [[0, 0, 0], [0, 0, top_z]]);
    polyhedron(points, concat(
        [for (j = [0:rows-2], i = [0:n-1]) let (k = (i+1)%n) [j*n + i, (j+1)*n + i, j*n + k]],
        [for (j = [0:rows-2], i = [0:n-1]) let (k = (i+1)%n) [(j+1)*n + i, (j+1)*n + k, j*n + k]],
        [for (i = [0:n-1]) [rows*n, i, (i+1)%n]],
        [for (i = [0:n-1]) [rows*n + 1, (rows-1)*n + (i+1)%n, (rows-1)*n + i]]), convexity = 6);
}

module cavity() rotate_extrude() polygon(concat([[0, -1], [r, -1]], [for (i = [1:len(inner)-1]) inner[i]]));

handle_end = R + handle_length;
hole_x = handle_end - end_width/2;

module handle_2d()
{
    end_r = end_width/2;
    steps = 20;
    // Smooth change of width from the neck to the end
    function half(t) = neck_width/2 + (end_width - neck_width)/2*(1 - cos(180*t))/2;
    difference()
    {
        // The closing makes the fillets between the handle and the bowl
        offset(-6) offset(6)
        {
            circle(R);
            polygon(concat([for (i = [0:steps]) [hole_x*i/steps, half(i/steps)]],
                           [for (i = [steps:-1:0]) [hole_x*i/steps, -half(i/steps)]]));
            translate([hole_x, 0]) circle(end_r);
        }
        if (hole_d > 0) translate([hole_x, 0]) circle(d = hole_d);
    }
}

module handle()
{
    steps = 3;
    // Chamfer on the bed, straight part, and rounded upper edge
    linear_extrude(bed_chamfer + epsilon) offset(delta = -bed_chamfer/2) handle_2d();
    translate([0, 0, bed_chamfer]) linear_extrude(handle_thickness - edge - bed_chamfer + epsilon) handle_2d();
    for (i = [1:steps]) let (a = 90*i/steps)
        translate([0, 0, bed_chamfer]) linear_extrude(handle_thickness - edge - bed_chamfer + edge*sin(a))
            offset(delta = -edge*(1 - cos(a))) handle_2d();
}

module spoon()
{
    text_label = label == "auto" ? str(amount, " ", unit) : label;
    difference()
    {
        union()
        {
            bowl_outside();
            handle();
        }
        cavity();
        translate([hole_x - end_width/2 - 1, 0, handle_thickness - label_depth]) linear_extrude(label_depth + 1)
            text(text_label, size = label_size, font = "DejaVu Sans:style=Bold", halign = "right", valign = "center");
    }
}

if (part == "spoon") spoon();
else if (part == "view") rotate([180, 0, 0]) spoon();
else if (part == "section") difference()
{
    rotate([180, 0, 0]) spoon();
    translate([-500, -1000, -500]) cube(1000);
}
else if (part == "cavity") intersection()
{
    cavity();
    translate([-500, -500, 0]) cube(1000);
}
