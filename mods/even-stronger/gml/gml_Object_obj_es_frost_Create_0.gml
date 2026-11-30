// a puzzle Noelle froze: its parts look like the frozen enemies in the overworld (obj_frozennpc)
depth = -10;
parts = scr_es_puzzle_parts();
icecolor = merge_color(c_navy, c_white, 0.8);
for (var i = 0; i < array_length(parts); i++)
{
    if (i_ex(parts[i]))
        parts[i].image_speed = 0;
}
// frozen viro rings don't turn to face Kris or fire (con -1 matches none of their states)
scr_es_viroring_freeze();
