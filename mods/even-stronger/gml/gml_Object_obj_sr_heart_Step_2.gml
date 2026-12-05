// green: the soul stays put in the middle of the box (Chapter 2's heart would still move with the arrows)
if (global.sr_soul == 1 && i_ex(obj_heart) && i_ex(obj_growtangle))
{
    obj_heart.x = obj_growtangle.x - 10;
    obj_heart.y = obj_growtangle.y - 10;
}
