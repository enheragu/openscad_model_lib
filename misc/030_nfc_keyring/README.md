# NFC keyring

Round keyring with an NFC tag inside and a logo on the front. The one in the images has the logo of [Molino Kwon](../028_molino_kwon).

| Front | Back | Parts |
|:----:|:----:|:----:|
| <img src="./../media/30_nfc_keyring_front_scad.png" alt="Front" width=280;/> | <img src="./../media/30_nfc_keyring_back_scad.png" alt="Back" width=280;/> | <img src="./../media/30_nfc_keyring_parts_scad.png" alt="Exploded view" width=280;/> |

It is made for round tags of 25 mm and 0.8 mm thick (`nfc_diameter` and `nfc_thickness`). To use another logo, change the `.svg` file in `svg_path`.

## Printed parts

The logos are separate parts, embedded in the base, so they can be printed in another color. Choose the part with `export`:

- `BL` and `BT`: lower and upper parts of the base. The tag goes between them.
- `LT` and `LNFC`: front logo and NFC logo for the back.
- `S`: base in a single part, without space for the tag.
- `A`, `AT`, `AL` and `AS`: assembly views.

`export_nfg_parts.sh` exports all of them to `stl`. Change the path of OpenSCAD before running it.
