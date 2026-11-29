// the knight's reach, frozen solid like a frozen enemy in battle (obj_frozennpc's draw), then shattered.
// The scene sets sprite_index (a snapshot of the beam) and the beam's box (bx0..by1, sprite coords).
con = 0;
timer = 0;
sounded = 0;
icecolor = merge_color(c_navy, c_white, 0.8);
image_xscale = 1;
image_yscale = 1;
image_speed = 0;
bx0 = 0;
by0 = 0;
bx1 = 64;
by1 = 64;
pieces = [];
st = 0;
