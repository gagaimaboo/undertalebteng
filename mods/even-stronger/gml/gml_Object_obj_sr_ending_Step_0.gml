t++;
switch (stage)
{
    case 0:
        // Ralsei's last words
        if (t < 40)
            exit;
        if (!waiting)
        {
            if (i >= array_length(lines))
            {
                stage = 1;
                t = 0;
                exit;
            }
            var ln = lines[i];
            global.typer = (ln[0] == 1) ? 74 : 75;
            msgset(0, ln[1]);
            var who = (ln[0] == 1) ? obj_sr_ralsei_enemy : obj_sr_susie_enemy;
            with (who)
                scr_enemyblcon(x - 10, y + 40, 10);
            if (i == 4)
            {
                with (obj_sr_susie_enemy)
                {
                    pose = 4;
                    posetimer = 30;
                }
            }
            waiting = 1;
            t = 40;
        }
        else if ((button1_p() && t > 60) || t > 260)
        {
            with (obj_writer)
                instance_destroy();
            waiting = 0;
            i++;
            t = 30;
        }
        break;
    case 1:
        // Ralsei dies like every enemy killed in Even Stronger: the game's own death animation (obj_deathanim)
        if (t == 1)
        {
            with (obj_sr_ralsei_enemy)
            {
                var spr = spr_ralseib_defeat;
                var d = instance_create(x + (2 * sprite_get_width(spr)), y, obj_deathanim);
                d.sprite_index = spr;
                d.image_index = 0;
                d.image_xscale = -2;
                d.image_yscale = 2;
                d.depth = depth - 1;
                visible = false;
            }
        }
        if (t > 150)
        {
            global.monster[1] = 0;
            stage = 2;
            t = 0;
            i = 0;
            waiting = 0;
        }
        break;
    case 2:
        // Susie
        if (t < 70)
            exit;
        if (!waiting)
        {
            if (i >= array_length(lines2))
            {
                stage = 3;
                t = 0;
                exit;
            }
            global.typer = 75;
            msgset(0, lines2[i][1]);
            with (obj_sr_susie_enemy)
            {
                pose = 3;
                scr_enemyblcon(x - 10, y + 40, 10);
            }
            waiting = 1;
            t = 70;
        }
        else if ((button1_p() && t > 90) || t > 300)
        {
            with (obj_writer)
                instance_destroy();
            waiting = 0;
            i++;
            t = 60;
        }
        break;
    case 3:
        // she drops her axe; the battle's over
        if (t == 20)
        {
            snd_play(snd_bump);
            global.monster[0] = 0;
            global.battlemsg[0] = "* Susie dropped her axe.";
            global.mnfight = 2;
            global.turntimer = 1;
            stage = 4;
            t = 0;
        }
        break;
    case 4:
        // once the battle has closed
        if (!global.fighting && !i_ex(obj_battlecontroller))
        {
            endt++;
            if (endt == 40)
            {
                // Even Stronger: Ralsei is dead (a kill), the carnival takes it from here (scr_es_city07_step)
                global.flag[2468] = 1;
                global.flag[2452] += 1;
                global.es_srfight = 0;
                instance_destroy();
            }
        }
        break;
}
