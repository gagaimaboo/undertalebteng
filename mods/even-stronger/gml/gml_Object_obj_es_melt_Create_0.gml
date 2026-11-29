// ToxicRing kill: the enemy melts in acid. It goes green, sags and spreads into a puddle while drops
// run off it and bubbles pop, then the puddle dries up. scr_defeatrun sets the sprite (the hurt
// sprite) and scale; x,y is where the enemy stood, like obj_deathanim.
t = 0;
image_speed = 0;
acid = make_color_rgb(130, 255, 70);
drips = [];
bubbles = [];
sdrip = scr_es_spr("es_acid_drip");
sbub = scr_es_spr("es_acid_bubble");
spud = scr_es_spr("es_acid_puddle");
snd_play_pitch(snd_splat, 0.6);
