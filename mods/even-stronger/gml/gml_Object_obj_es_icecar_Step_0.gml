// follows a car marker the game keeps (it may still move it) and draws it frozen in its place
if (!i_ex(target))
{
    instance_destroy();
    exit;
}
target.visible = 0;
x = target.x;
y = target.y;
depth = target.depth;
