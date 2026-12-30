# Can organizer

Parametric and stackable organizer for food cans. Cans lie on their side and roll to the front over a tilted floor, so when you take one the next one takes its place. It is loaded and unloaded from the front.


| Stacks of each type, with some empty levels | Side view of a `medium` stack |
|:----:|:----:|
| <img src="./../media/33_can_organizer_stack.png" alt="Stacks of each type" width="366"/> | <img src="./../media/33_can_organizer_side.png" alt="Side view of a stack" width="343"/> |

Only the floor is tilted (5 degrees). Modules are flat at the top and at the bottom, so all the modules of a type are the same. Each type has its own width and is stacked with others of the same type. Five levels of `standard_400g` or `medium` are as high as four levels of `flat` or `large`, while `small` is as low as its cans allow. There is also a lid for each type, that closes the stack, keeps the walls in place and can be used as a small shelf.

A `medium` stack next to a `large` module, and a `standard_400g` stack:

<img src="./../media/33_can_organizer_shelf_medium.jpg" alt="Medium stack with cans and glass jars, next to a large module" width="64%"/> <img src="./../media/33_can_organizer_shelf_400g.jpg" alt="Stack of 400g modules" width="32%"/>

## Parts

<img src="./../media/33_can_organizer_parts.png" width=700;/>

Each module holds three cans, one behind the other. Cans are measured over the rims, which is the widest part:

| `can_type` | Fits up to (diameter x height) | Used for | Module (width x depth x height) | Module | Lid |
|:----|:----:|:----:|:----:|:----:|:----:|
| `standard_400g` | 75 x 112 mm | 75 x 112 mm | 130 x 219 x 89 mm | 99 g, 3h 04min | 46 g, 46min |
| `medium` | 75 x 80 mm | 75 x 77 and 67 x 72 mm, glass jars of 67 x 80 mm | 90 x 219 x 89 mm | 80 g, 2h 22min | 33 g, 34min |
| `large` | 86 x 85 mm | 85 x 85 mm | 95 x 249 x 111 mm | 106 g, 3h 14min | 38 g, 39min |
| `flat` | 86 x 55 mm | 86 x 55 and 78 x 43 mm | 65 x 249 x 111 mm | 96 g, 2h 49min | 27 g, 29min |
| `small` | 67 x 42 mm | 67 x 42 and 64 x 40 mm | 52 x 219 x 81 mm | 66 g, 2h 00min | 20 g, 23min |

Weight and time are the ones given by Bambu Studio for a P1S, with PLA, 0.24mm layers and the Arachne wall generator. Cans stick out 1 to 2 cm at the front, the deepest ones (`flat` and `large`) need a shelf of 265 mm. `large` takes cans of up to 86 mm, as `flat`, so that both stacks have the same depth and height and line up when placed side by side.

Height of the stack with its lid, in mm:

| Levels | `standard_400g`, `medium` | `flat`, `large` | `small` |
|:----:|:----:|:----:|:----:|
| 2 | 184 | 229 | 168 |
| 3 | 273 | 340 | 249 |
| 4 | 362 | 451 | 330 |
| 5 | 451 | 562 | 411 |

## Customization

Main parameters in `can_organizer.scad`:

- `can_type`: one of the types above, or `custom` to use `custom_diam`, `custom_height` and `custom_shortest` (the shortest can that will be used in that module).
- `shelf_depth`: depth available. The number of cans that fit is computed from it and from the height of the printer (`max_print_height`).
- `height_ratio`: height of the module compared to the 400g one. `[4, 5]` makes four levels of this module as high as five levels of 400g cans, and `[1, 0]` uses the minimum height for the can. If the can does not fit, the console shows the height that it needs.
- `lanes`: columns side by side in the same module.
- `lid_solid`: set it to `false` for a lattice lid, it needs less plastic.
- `part`: `print` and `lid` are ready to be printed, `assembly` shows a stack with its cans.

`export.sh` exports all the modules and lids to `stl_output`, or only the types given as arguments:

```
./export.sh
./export.sh medium small
```

## Printing

- Modules are printed standing on their back, as exported. The lid is printed upside down. No supports needed.
- Add some brim (5 mm), as modules are tall and thin.
- Walls are 1.7 mm, four lines with a 0.4 nozzle, so infill does not matter.
- If the walls shake when the print gets tall, reduce the speed from there on.

## Stacking

Each module has a lock on top of each side wall, near the front. At the back, the walls of the next module fit between a tab of the back panel and two outer guides. That stops modules from sliding, but nothing holds them upwards: lift the stack from the bottom, or join the modules with zip ties through the holes of the walls.

The top and front edges of the walls are thicker. The top one stops the wall from shaking while it is printed, and the front one carries the weight of the levels above. With five levels full of 400g cans, the computed buckling load is about ten times the real one. That is for new PLA: it gets softer with time and heat, so do not go much higher.

Narrow stacks (`small` and `flat`) are easy to tip over sideways on their own. Place them next to another one and join both with a couple of zip ties through the holes of the walls.
