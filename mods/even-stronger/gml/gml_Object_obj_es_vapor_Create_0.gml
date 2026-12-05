// Undertale's monster death (obj_vaporized_new + obj_whtpxlgrav), for a Lightner: the sprite is
// eaten from the top, four rows a frame, and every pixel of each eaten row becomes a white speck
// that drifts up (gravity 0.2-0.7 upward, hspeed -2..2). UT reads each monster's rows from strings
// baked by hand (scr_newvapordata); here the rows are read off the sprite itself on the first draw.
// The caller sets sprite_index/image_index/image_xscale (x,y = the sprite's top-left on screen),
// and optionally follow (an instance) to ride along with it while it is still crumbling.
image_speed = 0;
image_xscale = 2;
image_yscale = 2;
line = 0;
rows = -1;
specks = [];
finishedreading = 0;
follow = noone;
fx = 0;
fy = 0;
scr_es_snd("es_vaporized", 1, 1);
