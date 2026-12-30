# Shoji lamp

> Printed and assembled, but not wired yet, so it might need some adjustments.

Lamp with the look of a shoji (Japanese paper door) and the size of a book, to be placed in a bookshelf. The structure is printed in wood PLA, with thin panels of white PETG glued on the inside instead of paper.

| Assembled | Parts |
|:----:|:----:|
| <img src="./../media/34_shoji_lamp_scad.png" alt="Assembled lamp, 145 x 210 x 50 mm" width="318"/> | <img src="./../media/34_shoji_lamp_parts_scad.png" alt="Exploded view" width="318"/> |

Covers, spine, top and back let the light out, only the bottom is solid. The LED strip is glued around a column, behind the wide bar of each cover, that hides its shadow. Both covers have two posts that rest on the column, so some books can be placed on the lamp when it is lying down.

There is another lamp with the same idea, but with the look of a real book: [book lamp](../035_book_lamp).

## Where to place it

<img src="./../media/34_shoji_lamp_placement_scad.png" alt="Seen from behind: standing next to other books and lying down, with the cable at the back. Seen from the front: lying down with the cable at one side" width="800"/>

The cable can come out of two places (`cable_exit`), and only `body` and the panel of its back are different:

- `back`: standing, or lying down with some space behind for the cable to turn.
- `bottom`: lying down with its back against the wall. The cable is at one side, and the lamp can not stand up.

<img src="./../media/34_shoji_lamp_cable_exits.jpg" alt="Two printed lamps, one with the cable in the back and the other one with the cable in the bottom" width="500"/>

*Left: `back`. Right: `bottom`.*

## Printing

How many of each to print, for each exit of the cable:

| Part | Material | `back` | `bottom` | Weight and time of each |
|:----|:----:|:----:|:----:|:----:|
| `body` | Wood PLA | 1 | - | 58 g, 2h 7min |
| `body_bottom` | Wood PLA | - | 1 | 57 g, 2h 5min |
| `lid`, `spine` and `top`, in the same plate | Wood PLA | 1 | 1 | 49 g, 1h 38min |
| `panel_cover` | White PETG | 2 | 2 | 19 g, 1h 52min |
| `panel_spine` | White PETG | 1 | 2 | 5 g, 35min |
| `panel_back` | White PETG | 1 | - | 5 g, 33min |
| `panel_top` | White PETG | 1 | 1 | 4 g, 25min |
| `holder` | **White PETG** | 1 | 1 | 17 g, 37min |
| `clamp` | Any, with 100% infill | 1 | 1 | 1 g, 4min |

`export.sh` exports all of them to `stl_output`, in the position to be printed. None of them needs supports. Weight and time are the ones given by Bambu Studio for a P1S, with 0.2 mm layers (0.1 mm in the panels) and its SUNLU Wood PLA profile for the wood.

- **The holder has to be printed in PETG, not in PLA**: the strip is glued to it, and PLA gets soft at 55-60 °C. Add a brim of 5 mm, as only its edge is on the bed. It is the same part in the book lamp.
- The panels are 0.6 mm thick, with 0.4 mm they broke when removed from the bed. The side on the bed is the one to be seen: a textured plate makes it look like paper.
- So that the lines of the panels are not seen with the light behind: first layer of 0.2 mm and the others of 0.1 mm, one wall, and monotonic solid infill at 0° and 50 mm/s in all the layers.
- Let the bed cool down before removing panels and lattices, and bend the plate instead of pulling from them.
- The bars of the back of `body` are printed standing, and they are fragile until its panel is glued.
- Print `cord_clamp_test` first (2 g, 15 min), to try the clamp with the real cable.

## Other materials

- 40 cm of 230 V LED strip, up to 10 mm wide and 5 W in total. 36 cm of them fit in the holder, the rest goes along the bottom.
- Round cable with double insulation, 2 x 0.75 mm² and from 5.7 to 6.8 mm of diameter, and a two-pole plug. One of 3 x 0.75 mm² also works.
- 1 A fuse with a closed holder, and heat shrink.
- 2 M2.5x8 pan head screws for the clamp, and 1 countersunk M3x10 to close the lamp. They go directly into the plastic.
- Thin double sided tape, of 3 or 4 mm, or cyanoacrylate glue for the panels. A glue stick does not hold on PETG.
- Optional: washi paper, to glue it between the wood and the panels if you prefer its look.
- Matte white card for the inside of the bottom, to reflect the light: two of 41 x 40 and 48 x 34 mm. If the back is always against a wall, glue another one of 180 x 37 mm to the inner side of its panel, and the covers get that light. Not aluminium foil: it conducts, and it could touch a connection.

## Assembly

| Parts | Panels and strip glued (steps 1 and 3) |
|:----:|:----:|
| <img src="./../media/34_shoji_lamp_step_parts.jpg" alt="Wood parts, panels, holder, strip, cable and plug" width="400"/> | <img src="./../media/34_shoji_lamp_step_panels.jpg" alt="Panels glued to the wood, and strip around the holder" width="400"/> |
| **Holder in its rail (step 5), clamp still to be fitted** | **Closed (step 6)** |
| <img src="./../media/34_shoji_lamp_step_strip.jpg" alt="Open lamp with the holder and the strip inside" width="400"/> | <img src="./../media/34_shoji_lamp_step_closed.jpg" alt="Two closed lamps" width="400"/> |

1. Glue the panels to the inner side of the wood, with the textured side to it. Put the tape or the glue only on the frames.

   <img src="./../media/34_shoji_lamp_panels_scad.png" alt="Each panel next to its wood part, with the cable in the back" width="700"/>

   - The two `panel_cover` click on the posts of `body` and `lid`. The cut corner goes next to the clamp in `body`, and next to the lug of the screw in `lid`.
   - `panel_spine` and `panel_top` fit in two small guides.
   - The panel of the back has one guide in the upper end. The other end goes just over the clamp or, in `body_bottom`, between the clamp and the wall.

2. Press `spine` and `top` into the grooves of `body`. They hold without glue, but a small drop in the joints makes them firmer. Do not glue `lid`: it clicks onto the other parts and is held by the screw. Glue the card to both sides of the rail of the bottom, the one of 48 mm under the screw. It must stay 3 mm below the edge, where the lid goes in. With `body_bottom`, trim the one next to the clamp.
3. Glue the strip to the holder: up one side, around the top and down the other side.
4. Fix the cable with the clamp and connect it, see below.
5. Slide the foot of the holder into the rail of the bottom. Keep the wires and the fuse on the bottom, away from the strip.
6. Press `lid` until it clicks, and put the M3x10 in the bottom. To open it, take the screw out and pry from the notch of the back.

## Cable and wiring

> **This is mains voltage.** Work always with the cable unplugged, and do not plug it in while the lamp is open.

<img src="./../media/34_35_lamps_clamp_scad.png" alt="Clamp of the cable: parts, assembled and section" width="600"/>

The clamp holds the sheath of the cable, so that pulling from it does not reach the connections.

1. Screw both M2.5 once without the cable, to cut the thread. Use a thin screwdriver, up to 5 mm: the wall is close.
2. Put the cable through the hole from outside, with around 15 cm inside, and tighten both screws little by little. The bar has to bite the sheath without crushing it.
3. Pull firmly. If the cable moves, do not go on.
4. Connect it as in the drawing. Cover each joint with heat shrink, so that no metal can be seen or touched, and leave the wires loose.

<img src="./../media/34_35_lamps_wiring.png" alt="Plug, cable, clamp, fuse, connector of the strip and LED strip" width="800"/>

- With a cable of three wires, cut the green and yellow one and insulate it at both ends. The lamp has no metal to connect to earth. Never use it for anything else.
- Cut the strip only at its marks, and seal the free end with its cap.
- Before leaving it alone, keep it on for 3-4 hours, closed, watched and **in its final place, with the books around it**, which is where it gets hotter. If the column or the upper part of the wood get over 45 °C, use a shorter strip or leave some space around it.

## Customization

Main parameters in `shoji_lamp.scad`:

- `book_width`, `book_height` and `book_thickness`: size of the lamp. From 210 mm high the holder is always the same part, but over 230 mm the upper part gets darker.
- `frame`, `bottom_frame`, `side_frame`, `stile` and `bar`: width of the wood. The frame needs some space to glue the panels, and the stile hides the column.
- `columns` and `rows`: holes of the lattice. Each cover has two doors, with `columns` each.
- `panel_thickness`: export again `body` and `lid` if it changes, as they hold the panels.
- `snap_interference`: increase it if the parts are loose, decrease it if they are hard to fit (steps of 0.05).

The size of the hole for the cable is in `utils/cord_clamp.scad`.
