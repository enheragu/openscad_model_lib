# Christmas name tags

Tags with a name, for the Christmas presents or to mark the place of each one at the table.

<img src="./../media/19_christmas_tag_name.jpg" alt="Printed tag" width=400;/>

There are two versions, one with Santa's hat (`christmass_tag_name.scad`) and one with a crown for the Three Wise Men (`three_wise_tag_name.scad`):

<img src="./../media/19_christmas_tag_name_scad.png" alt="Tag with Santa's hat" width=400;/> <img src="./../media/19_three_wise_tag_name_scad.png" alt="Tag with a crown" width=400;/>

Write the name in `string`. The length of the tag is computed from the number of letters, so it might need some adjustment: use `width_compensation` for the length and `height_compensation` to center the text.

Each color ends at a different height, so the tag can be printed by changing the filament at that layer. With the default `tag_width_min` the base is 1 mm, the text and the border reach 1.5 mm, and the white parts of the hat reach 2 mm.

## Credits

Santa's hat is copied from this [model](https://www.thingiverse.com/thing:1862013/files).
