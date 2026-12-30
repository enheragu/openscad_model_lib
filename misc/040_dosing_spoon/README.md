# Dosing spoon

Spoon to measure creatine, or any other powder. The size of the bowl is computed from the amount, in grams or in ml, for a spoon levelled at the rim.

<img src="./../media/40_dosing_spoon_scad.png" alt="Spoon as used, as printed with the amount on the handle, and section" width="800"/>

| Spoon | Volume | Bowl, inside (mm) | Size (mm) |
|:----:|:----:|:----:|:----:|
| 3 g | 5 ml | 24.6 x 16.8 | 109 x 30 x 18.4 |
| 4 g | 6.7 ml | 27.1 x 18.5 | 111 x 32.5 x 20.1 |
| 5 g | 8.3 ml | 29.2 x 19.9 | 114 x 34.5 x 21.5 |

The grams are for a density of 0.6 g/ml, which is only an estimate for creatine. The 4 g spoon gives between 3 and 5 g for any density from 0.45 to 0.75 g/ml.

## Adjusting the density

The density changes with the brand and with how packed the powder is. To get the real one, weigh 10 levelled spoons, and divide the grams of one by its volume in ml. Then export the spoon again with it:

```
DENSITY=0.52 ./export.sh 4g
```

## Printing

Print it as exported, upside down: the rim and the handle are on the bed, and the bowl closes at 45 degrees. It needs no supports. The 4 g one takes 7 g of PLA and 17 min, with 0.2 mm layers and 15% infill.

Use it dry, and wash it by hand: the layers hold remains, and PLA deforms in the dishwasher.

## Customization

`export.sh` exports the spoons of 3, 4 and 5 g to `stl_output`, or the amounts given as arguments:

```
./export.sh
./export.sh 2.5g 10ml
```

- `amount`, `unit`, `density`: the size of the bowl. With `unit = "ml"` the density is not used.
- `straight`: more for a narrower and deeper bowl, for example to go through the mouth of a jar.
- `petals`, `petal_depth`, `twist`: drawing outside the bowl. 0 petals for a smooth one. The inside is always smooth.
- `handle_length`, `end_width`, `hole_d`: handle, and hole to hang it.
- `label`: text on the handle, by default the amount.
