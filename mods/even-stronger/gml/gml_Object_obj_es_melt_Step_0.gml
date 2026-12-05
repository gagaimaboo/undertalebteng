t++;
var w = sprite_get_width(sprite_index) * image_xscale;
var h = sprite_get_height(sprite_index) * image_yscale;
var bx = x - (sprite_get_xoffset(sprite_index) * image_xscale);
var by = y - (sprite_get_yoffset(sprite_index) * image_yscale);
var melt = clamp(t / 50, 0, 1);
// drops run off the body while it melts
if (t < 50 && (t % 3) == 0)
    array_push(drips, [bx + random(w), by + (h * melt) + random(h * (1 - melt)), 0, random_range(1, 2.5), 0]);
// bubbles boil up on the surface
if (t > 10 && t < 80 && (t % 7) == 0)
    array_push(bubbles, [bx + (w * 0.15) + random(w * 0.7), (by + h) - 6 - random(10), 0]);
if (t == 25)
    snd_play_pitch(snd_reverse_splat, 0.5);
var keep = [];
for (var i = 0; i < array_length(drips); i++)
{
    var d = drips[i];
    d[4]++;
    d[2] = min(2, floor(d[4] / 4));
    if (d[2] == 2)
    {
        d[3] += 0.4;
        d[1] += d[3];
    }
    if (d[1] < (by + h + 6))
        array_push(keep, d);
}
drips = keep;
keep = [];
for (var i = 0; i < array_length(bubbles); i++)
{
    var b = bubbles[i];
    b[2] += 0.25;
    if (b[2] < 4)
        array_push(keep, b);
}
bubbles = keep;
if (t > 140)
    instance_destroy();
