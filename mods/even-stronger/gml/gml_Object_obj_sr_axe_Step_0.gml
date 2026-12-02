life++;
counter += 1;
if (counter >= 3)
{
    image_angle += 45;
    counter = 0;
}
if (!i_ex(obj_growtangle) || life > 600 || (life > 20 && x > (scr_sr_box_r() + 120)))
    instance_destroy();
