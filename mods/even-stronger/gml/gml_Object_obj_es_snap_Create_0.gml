// Kris snaps. The world goes red and everyone becomes a black silhouette. Kris stays where he
// stands and swings: slowly at first, then faster and faster until it's too fast to follow. Every
// swing lands Kris's real FIGHT slash on the next of the trio, in order; 13 hits each, and each one
// turns to dust on their 13th. Then the fight pays out like a normal win.
t = 0;
depth = -99999;
red = 0;
killed = 0;
caster = 0;
order = [];
for (var s = 0; s < 3; s++)
    if (global.monster[s] == 1)
        array_push(order, s);
cur = 0;            // which of them Kris is cutting
hits = 0;           // hits on that one so far
nexthit = 40;       // the first swing
interval = 24;      // frames between swings; shrinks every swing
lastswing = -100;
fx = [];            // slash effects: [x, y, age]
shk = [0, 0, 0];    // per-enemy hit shake
endt = -1;
global.monstergold[3] = 0;
global.monsterexp[3] = 0;
// the music dies with them: silence until the aftermath
snd_free_all();
// freeze the battle: no more turns from here on
instance_deactivate_object(obj_battlecontroller);
instance_deactivate_object(obj_dbulletcontroller);
