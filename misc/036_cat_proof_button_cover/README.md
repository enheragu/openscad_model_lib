# Cat proof button cover

> I have not printed this one yet, so it might need some adjustments.

Hinged cover for the touch buttons of an appliance. My cat likes to walk over it, and turns it on and off without wanting to. With the lid closed the buttons cannot be touched, and it opens to use them.

| Closed | Open | Parts, as printed |
|:----:|:----:|:----:|
| <img src="./../media/36_cat_proof_button_cover_scad.png" alt="Cover closed" width="300"/> | <img src="./../media/36_cat_proof_button_cover_open_scad.png" alt="Cover open" width="300"/> | <img src="./../media/36_cat_proof_button_cover_parts_scad.png" alt="Base and lid as printed" width="300"/> |

The buttons are in a raised area, 5 mm over the border of the top face, next to the grill. The base is glued on that border, around the end of the raised area, and its top is level with it. The lid lies on both and turns around a hinge on the outer edge, over the border. It stops at about 135 degrees, so it stays open by itself.

The lid does not touch the glass of the buttons. There is a gap of 2 mm under it, as touch buttons can work through thin plastic: with the gap, a paw on the lid is too far from them. The lid rests on the frame of the glass, and on the glass only next to the grill, far from the buttons. It ends before the slats of the grill, so it does not block the air.

## Measures

All the measures come from two photos with a tape as reference, taken from above. The tape gives the scale along it, and the lines of the grill and of the edges give the perspective. With them, the photos are flattened to the plane of the raised area (and to the one of the border, 5 mm lower), so that any distance can be measured on them. Both photos give the same values within 0.3 mm.

<img src="./../media/36_cat_proof_button_cover_measures.jpg" alt="Flattened photo with the measured outlines" width="380"/>

Some things that cannot be guessed from the image alone: the step is not vertical but a slope about 5 mm wide, and the flat part of the border is only about 9 mm wide. That is why the hinge is on the border and not printed in place: a print in place hinge needs thicker knuckles, and the base would be cut in pieces under them.

Before printing the whole cover, **print the template**. It is a flat copy of the base, 1 mm thick, that takes a few minutes. Place it on the border: it should go around the raised area without touching it, not reach the rounded outer edge, and end before the slats of the grill. Also check that the raised area is really 5 mm high (`step_height`).

## Printing

- Base and lid are exported in the position to be printed: the base as it is placed, and the lid upside down. No supports needed.
- If the appliance blows hot air through the grill, print them in PETG. PLA gets soft at 55-60 °C.

`export.sh` exports all the parts to `stl_output`, or only the ones given as arguments:

```
./export.sh
./export.sh template
```

## Assembly

1. The pin of the hinge is a piece of **1.75 mm filament**, about 116 mm. Close the lid on the base and push the filament from the front end. It stops at the back end, the hole is blind there. If it is loose, add a drop of glue at the front end.
2. Clean the border with alcohol and stick the base on it, against the slope of the raised area. Double sided tape can be removed later without damaging the appliance. If it is thicker than a film, set its thickness in `adhesive` so that the top of the base stays level with the raised area.

The holes for the pin are tight in the base and loose in the lid. If the filament does not go in, open them with a 2 mm drill bit, or change `pin_fit`.

## Customization

The measures of the appliance are at the beginning of `button_cover.scad`, with X from its outer end to the grill and Y from front to back. Other parameters:

- `air_gap`: gap between lid and glass. A thicker lid (`lid_thickness`) allows a bigger one.
- `cover_end`: where lid and base end. The frame of the grill starts at 63.3 mm and its slats at 66.9 mm.
- `edge_inset`, `step_clearance`: how far the base stays from the outer edge of the border and from the slope.
- `knuckles`, `knuckle_d`, `hinge_clearance`: the hinge. `knuckles` has to be odd.
- `part`: `assembly` and `open` show the cover on a rough model of the appliance, `print` both parts as printed, and `base`, `lid` and `template` each part alone.
