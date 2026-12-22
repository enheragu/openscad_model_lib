# Bottle labels

Labels for the soap bottles of the kitchen sink, printed flat in two colors, olive green and black, with a simple drawing that a 0.4 mm nozzle can print.

| Printed labels | Model |
|:----:|:----:|
| <img src="./../media/38_bottle_labels_printed.jpg" alt="Three amber bottles with the olive green labels Jabón de Manos, Fregar a Mano and Fregar a Guante" width="450"/> | <img src="./../media/38_bottle_labels_scad.png" alt="The three labels" width="220"/> |

There are three: `hand_soap` (*Jabón de Manos*), `dish_hand` (*Fregar a Mano*) and `dish_glove` (*Fregar a Guante*). They are 60 x 30 x 0.8 mm, for bottles of 74-75 mm.

The front face is printed on the bed. Frame, text and icon are inlaid in it, flush and 0.4 mm deep (the first two layers): they are the `ink` part, which fills a hole of the `base`.

## Sized for the nozzle

In the first layer a 0.4 mm nozzle cannot draw lines thinner than about 0.5 mm, so every line of ink, and every gap between two lines, is at least that wide. The text is Roboto Slab Bold with 5.5 mm capitals (below 3.5 mm even bold fonts get too thin), the frame is a single 0.8 mm line and the icons are solid.

`part = "check"` marks in red the ink thinner than `min_ink`, and in blue the gaps narrower than `min_gap`. Small marks at inner corners and at the tips of shapes are normal.

## Printing

| Labels | Weight and time |
|:----|:----:|
| `all`, the three in one plate | 5.2 g, 16 min |
| `hand_soap`, `dish_hand` or `dish_glove` | 1.8 g, 3 min without the changes |

Given by Bambu Studio for a P1S with 0.2 mm layers. The time of the plate includes the routine of the filament changes, but not the time you take to change the filament.

**`bottle_labels.3mf` is ready to print**, with the three labels. Start with the olive green loaded. It pauses twice: load the black at the first pause (layer 1), and the olive green again at the second one (layer 2).

To make the project again:

1. Load the `base` and the `ink` of a label (or of `all`) at once, as a single object with two parts. Use filament 1 for the base and filament 2 for the ink.
2. Use the printer `Bambu Lab P1S 0.4 nozzle - NoAMSMulticolor`. Its filament change G-code is the one of [030_nfc_keyring](../030_nfc_keyring), revised so that it also pauses at the first change. Its first line must say "revisado 2026-12-22"; if not, copy it from `bottle_labels.3mf`.
3. Use `Generic PLA` for both filaments, not `Bambu PLA Matte - Multicolor-no-AMS`, which would pause twice at each change.
4. Use 0.20mm Standard, also 0.2 mm in the first layer, with Arachne walls. Turn off brim, supports and prime tower.

A textured plate gives the front face a matte finish, like in the photo.

`./export.sh` exports base and ink of every label to `stl_output`, or only those of the labels given as arguments, like `./export.sh all`. It takes a couple of minutes.

## On the bottle

Shape the labels before gluing them, or the PLA will try to get flat again:

1. Dip the label for a few seconds in hot water (70-80 °C).
2. Press it against the bottle until it cools.

Then glue it to the clean glass, for example with transparent double sided tape.

## Customization

- `labels`: name, two lines of text and icon (`dispenser`, `hand` or `glove`) of each label. Export new ones with `./export.sh <name>`. The text must fit at the left of the icon: `Jabón de`, the longest, is 32 mm.
- `label_size`, `corner_radius` and `thickness`: the size of the labels.
- `ink_depth`: how deep the ink goes, a multiple of the layer height.
- `frame_inset`, `frame_width`, `font`, `cap_height`, `line_spacing`, `icon_height`, `icon_slot` and `padding`: the drawing. If the font changes, measure again `cap_ratio`, the height of its capitals for a size of 1.
- `part`:
  - `assembly`: front face up, in color.
  - `base` and `ink`: as printed, upside down and mirrored.
  - `check`: marks the lines and gaps that are too narrow.
