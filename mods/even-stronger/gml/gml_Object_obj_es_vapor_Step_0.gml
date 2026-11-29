if (follow != noone && instance_exists(follow))
{
    x = follow.x + follow.sinerx + fx;
    y = follow.y + follow.sinery + fy;
}
// obj_whtpxlgrav: action_set_gravity(90, ...) pulls up; gone once it leaves the screen
var keep = [];
var cl = camerax() - 20;
var cr = camerax() + 660;
var ct = cameray() - 20;
for (var i = 0; i < array_length(specks); i++)
{
    var p = specks[i];
    p[3] -= p[4];
    p[0] += p[2];
    p[1] += p[3];
    if (p[1] > ct && p[0] > cl && p[0] < cr)
        array_push(keep, p);
}
specks = keep;
if (finishedreading && array_length(specks) == 0)
    instance_destroy();
