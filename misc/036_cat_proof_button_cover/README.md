# Cat proof button cover

Hinged cover for the touch buttons of an appliance. My cat likes to walk over it, and turns it on and off without wanting to. With the lid closed the buttons cannot be touched, and it opens to use them.

| Without the cover | With the cover |
|:----:|:----:|
| <img src="./../media/36_cat_proof_button_cover_no_cover.jpg" alt="Appliance without the cover" width="300"/> | <img src="./../media/36_cat_proof_button_cover_printed.jpg" alt="Printed cover on the appliance, open" width="300"/> |
| <img src="./../media/36_cat_proof_button_cover_no_cover_cat.jpg" alt="The cat standing on the buttons" width="300"/> | <img src="./../media/36_cat_proof_button_cover_printed_cat.jpg" alt="The cat standing on the closed cover" width="300"/> |

| Closed | Open | Parts, as printed |
|:----:|:----:|:----:|
| <img src="./../media/36_cat_proof_button_cover_scad.png" alt="Cover closed" width="300"/> | <img src="./../media/36_cat_proof_button_cover_open_scad.png" alt="Cover open" width="300"/> | <img src="./../media/36_cat_proof_button_cover_parts_scad.png" alt="Base and lid as printed" width="300"/> |

The buttons are in a raised area, 5 mm over the border of the top face, next to the grill. The base is glued on that border, around the end of the raised area: it fills the border from the outer edge to the step, and its top is level with the raised area. The lid lies on both and turns around a hinge on the outer edge, over the border. It stops at about 135 degrees, so it stays open by itself.

The lid does not touch the glass of the buttons. There is a gap of 2 mm under it, as touch buttons can work through thin plastic: with the gap, a paw on the lid is too far from them. The lid rests on the frame of the glass, and on the glass only next to the grill, far from the buttons. It ends before the slats of the grill, so it does not block the air.

## Measures

All the measures come from two photos with a tape as reference, taken from above. The tape gives the scale along it, and the lines of the grill and of the edges give the perspective. With them, the photos are flattened to the plane of the raised area (and to the one of the border, 5 mm lower), so that any distance can be measured on them. Both photos give the same values within 0.3 mm.

<img src="./../media/36_cat_proof_button_cover_measures.jpg" alt="Flattened photo with the measured outlines" width="380"/>

Beware of shadows: in both photos there is a dark band, about 5 mm wide, in front of the step and at its outer side. It looks like a slope, but the step is vertical, and the band is its shadow on the border, cast by a lamp. The camera was over the glass, so a slope would be seen on all sides, also at the back, and there the step shows no band at all.

The base fills the border: it ends flush with the outer edge, and 0.4 mm away from the step. That way it cannot move once placed, and there is no slit around it where dust could collect. Its bottom edge against the step is chamfered, for the first layer, which spreads a bit, and in case the foot of the step is rounded.

<img src="./../media/36_cat_proof_button_cover_section.png" alt="Section of the cover on the appliance" width="500"/>

Before printing the whole cover, **print the template**. It is a flat copy of the base, 1 mm thick, with a rim 3 mm wide as high as the base against the step. Place it around the raised area: it should go in without forcing it and not move, its outer side should be flush with the outer edge, its arms should end before the slats of the grill, and the top of the rim should be level with the raised area. If it does not go in, or it is loose, change `step_clearance`. If the rim is higher or lower, the raised area is not 5 mm high: change `step_height`.

## Printing

- Base and lid are exported in the position to be printed: the base as it is placed, and the lid upside down. No supports needed.
- If the appliance blows hot air through the grill, print them in PETG. PLA gets soft at 55-60 °C.

`export.sh` exports all the parts to `stl_output`, or only the ones given as arguments:

```
./export.sh
./export.sh template
```

## Assembly

1. The pin of the hinge is a piece of **1.75 mm filament**, about 118 mm. Close the lid on the base and push the filament from the front end. It stops at the back end, the hole is blind there. If it is loose, add a drop of glue at the front end.
2. Clean the border with alcohol and stick the base on it, around the raised area. Double sided tape can be removed later without damaging the appliance. If it is thicker than a film, set its thickness in `adhesive` so that the top of the base stays level with the raised area.

The holes for the pin are tight in the base and loose in the lid: 2.15 and 2.4 mm in the model, as horizontal holes print narrower. If the filament does not go in, open them with a 2 mm drill bit, or make them wider with `pin_fit`.

## Customization

The measures of the appliance are at the beginning of `button_cover.scad`, with X from its outer end to the grill and Y from front to back. Other parameters:

- `air_gap`: gap between lid and glass. A thicker lid (`lid_thickness`) allows a bigger one.
- `cover_end`: where lid and base end. The frame of the grill starts at 63.3 mm and its slats at 66.9 mm.
- `edge_inset`: how far the cover stays inside the outer edge, 0 to end flush with it.
- `step_clearance`: gap between the base and the step, the slit seen from above.
- `knuckles`, `knuckle_d`, `hinge_clearance`: the hinge. `knuckles` has to be odd.
- `part`: `assembly` and `open` show the cover on a rough model of the appliance, `print` both parts as printed, and `base`, `lid` and `template` each part alone.
