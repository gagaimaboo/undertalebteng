# Susie & Ralsei fight (Even Stronger, replaces the carnival Queen fight)

Built first as a **separate test build** on a clean Chapter 2 (`fight_sr/`, its own patcher exe and
standalone zip that boots straight into the fight). Ported into Even Stronger only once the user says
it's good. Music: placeholder until the user sends the OST.

## Rules from the user
- No sparing. The fight only ends by killing them.
- Flag 2466 ("Who do you think you are.") makes the fight harder. In the test build it's a menu toggle.
- Susie can only be weakened by attacking her enough (HP gate). Same for Ralsei before the ult.
- Make it feel like Toby Fox made it. Study the secret bosses (Spamton NEO, the Roaring Knight, MAINLY
  Gerson, only the ~21 patterns Gerson actually uses in game), all chapters except Ch1.
- Reuse the spinning axe animation from Susie's original (Ch1) axe attack for every axe.

## Bullet vocabulary (taught by attacks 1-2)
- **Normal axe**: Gerson's green-soul spear (`obj_spearshot`, special 0). Block it with the shield.
- **Yellow axe**: like Undyne's yellow spears. Flies past and comes back from the opposite side
  (Gerson's `swingaround` spear is the base; don't copy Undyne).
- **Rude buster**: Gerson's shell (`bouncespear`), but faster, bouncier, more fluid.
- **Red buster**: takes 2 blocks; after the first block it turns into a rude buster.
- Colored busters change the soul: a buster as big as the box hits you and swaps the soul mode.

## Soul modes
- red (normal), green (Gerson shield, Ch4 `obj_spearblocker`), purple (Ch5 `obj_purplecontrols`
  mode 1 = lanes), purple grid (Ch5 pink fight, `obj_purplecontrols` mode 0, 4x4 grid).

## Attack order
Susie phase: 1, 2 once, then 3-12 loop. 12 ends with the purple switch and the cutscene once Susie
is weakened (HP gate). Ralsei phase: 13-17 loop until Ralsei's HP gate, then 18, then 19 (ult), then
Ralsei can be killed and the ending cutscene plays (my own take).

1. Susie's original axe attack; ~3s in, a RED buster as big as the box hits you -> purple soul.
   Basic, a few axes. Demo of a soul mode.
2. Same idea in purple; ~3s in a GREEN rude buster -> green soul (Gerson). Teaches normal axe,
   yellow axe, rude buster.
3. Green soul, basic but with some difficulty (Gerson-style).
4. Same as 3 (recurring theme; learn how Toby makes it hard).
5. Showcases the rude buster.
6. Showcases yellow axes.
7. Yellow axes + rude busters.
8. Green soul with more sides (diagonals, Gerson already has it), yellow + normal axes.
9. All busters, in circles. RED busters (2 blocks, 2nd phase = rude buster). Circles going opposite
   ways 3 times, then zig-zags (up down up down left down right up up right), then Susie RUDE BUSTERS
   the whole box and sneaks an axe in.
10. Red soul (10-12). Jevil-like: rude busters circle around, alternating direction; Susie sometimes
    throws a buster onto the box that explodes in an X; dodge the particles.
11. Exploding busters, bigger. Sometimes thrown at a box corner, exploding into 3 rude busters with
    tiny gaps (fit between) while dodging the X ones. Must be possible.
12. Buster thrown at a box corner; it stretches and bounces off walls leaving a fire trail; fit through
    the gaps (Gerson's red-soul shell attack for visuals/vfx). Ends switching to purple soul.
    -> cutscene: Susie is weakened, Ralsei fights.
13. Purple GRID (pink fight). Ralsei places fire that ignites and bursts into fire particles. Getting
    hit gives Burnt (like karma: HP ticks down a little). (Ch5 pink fight has `list_burnt`.)
14. Normal purple. Ralsei sings; notes become bullets moving randomly up/down with a warning of where
    they'll move (never impossible). SOME leave trails of yellow pellets (like the titan spawn fight)
    worth 3 TP.
15. Ralsei is a titan spawn (theory): ~5 creatures spawn, brighten them away while dodging dark FIRE
    Ralsei throws (knight fire sprite). Lasts until all are wiped out.
16. Red soul, bigger box, dark fire in the center spawns a ring every 2s that spins while moving out;
    gaps start big and shrink, and the spawn interval shrinks over time. (Built as: evenly spaced flames with
    short gaps between every pair, like the Titan Spawns' ring bursts; a few more flames each ring. Same in 19.)
17. Ralsei burns the box walls (touching them hurts, like the knight's star attack). Fire thrown from
    the right, plus spinning gapped rings; near the end every fire explodes into a fast ring.
18. Susie gets back up: a BARRAGE of red busters, reaction based; near the end a full circle of rude
    busters you must hit, then turn to hit the ones that cycle back.
19. ULT: box fills the screen, everything else hidden. Attack 16 but harder; rude busters keep coming
    (more over time), move up while watching the fire. Then Ralsei can be killed -> ending cutscene.

## What Toby's code does (notes for difficulty)
- Gerson patterns are spawn lists: (direction, speed, arrival frames, special, wait). Difficulty comes
  from RHYTHM: a `beat` constant, waits of beat*0.5 / beat*2 (syncopation), arrival-time stacking
  (different speeds landing on the same beat), sudden speed changes mid-pattern (6 -> 18), and a
  flourish at the end (three fast hits at beat*0.35).
- First use of a mechanic is slow and isolated, later patterns remix it.
- Fakeouts: shells with hp 2-3 bounce back after a block; redhammer fakeout.
- Everything is telegraphed (per-direction sounds snd_statue_left/up/right/down, gradient telegraph).
- Gerson's used order: 1,2,3,4,72,70,6,7,12,9,47,70,13,14,53,55,56,220, then 19 forever.

## Ch2 battle plumbing
- Boot: obj_initializer2 Step, before `room_goto(roomchoice)`.
- Enemies: scr_enemy_object_init, talk in scr_isphase("enemytalk"), bullets in scr_isphase("bullets").

## Status: test build 0.2.0 (all 19 attacks, the cutscene, the ending)
- Boots into a menu: start attack 1-19, route (Normal / "Who do you think you are."), START.
  Game over and the ending both come back to it. `./build_fight.sh <DELTARUNE>` makes
  dist/fight/SusieRalseiFightTest.exe and dist/fight/SR_Fight_Test.zip (own save folder).
- Green soul: Gerson's real shield/spears from Chapter 4 (obj_spearblocker, obj_spearshot), the shield
  redrawn as Kris's sword (art/sr_kris_sword.png). Yellow axes swing round the sword (16 frames) and
  come in from behind. Rude busters = Gerson's shells (hp 2, swing back after a block) with a 20-frame
  swing instead of 34. Red busters: 2 blocks, the first one turns them into a rude buster.
- Purple soul: Chapter 5's own obj_purplecontrols (transplant5.txt): mode 1 = the strings (attacks 1, 2,
  14), mode 2 = the grid of Pink's fight (attack 13). Burnt: HP drains 1 every 4 frames after a hit.
- Attack 13: own code, played like Pink's bombs: Ralsei lobs fire onto grid points, the landing point and its
  row and column flash while it flies, then it bursts along both. Attack 14: real note sprites (Ch2's beamed
  eighths, Ch5's eighth), faster, in a wider box. Ralsei sings THE WORLD REVOLVING (from the user's MIDI,
  190 BPM): the intro hook is sung only, every lead note is sung and flies at you on its beat.
- Attack 10: Susie's ring (own take on Jevil's spade ring). Attack 12: Gerson's real shell pinball.
  Attack 15: Chapter 4's real Titan Spawn bullets and soul light (Ch4's own obj_heart light-aura draw, patched into
  Ch2's heart, patches/bright.es). The spawns are 1.7x bigger here, breathe fire at the soul (they glow first) and
  up to four times a turn (every ~3s) one swells and bursts into a ring of fire with a gap. Ten spawns. No dark fire from Ralsei.
- Fire: the Roaring Knight's dark fire (Ch3 spr_roaring_fire2) and ground fire (spr_rk_split_flame) for
  Ralsei; Ch4's incense fireball for the fire trail and the grid fires; Ch4 Titan Spawn sprite.
- Gates: Susie at 0 HP is down (HP stays 1), her finale (12) comes next, then the cutscene. Ralsei is
  untouchable while Susie stands. Ralsei at 0 HP -> 18 -> 19; after the ult his next 0 HP is death:
  the ending (Ch2's own obj_deathanim, like every kill in Even Stronger).
- Attack 17: the Roaring Knight's star attack done with fire, own code (art/sr_f*.png, own pixel art): Ralsei
  raises his hand, a line of fire flickers across, it opens into a cone of fire and fire stars pour out growing,
  spinning and weaving like flames; the cone shuts, the stars brake and float up like heat while they heat up, and
  burst two at a time from the farthest back toward Ralsei. The stream always leaves a drifting lane open;
  stars that burst well outside the box just fizzle. What they burst into is Ralsei's own:
  3 embers thrown up like firework sparks that fall in arcs (the arcs show dotted while the star heats up) and
  fizzle on the floor; or (volley 3, and 2 on hard) a pinwheel of 3 flames that spins where the star was, then
  flings them off along the spin, each flashing the way it'll go just before.
  Burning walls: own flame tiles; the burn strips follow the box and only reach 3px past where the soul's
  hitbox stops (6.75/6.25/4.75/4.25 px from the left/top/right/bottom edge), so only hugging a wall burns.
- HP: Susie 7500 (hard 9000), Ralsei 4500 (hard 5400): a turn of FIGHT + Ice Shock does ~450-600 on this route
  and Snowgrave ~1500, so you see every attack before they go down.
- Hard route: shots 15% faster, 15% less time between them, more HP.
- Grazing doesn't shorten turns here (timepoints 0), so every attack plays out in full.
- Music: placeholder (berdly_battle_heartbeat_true.ogg) until the OST.
- Ult (19), rebuilt: the battle box is the whole screen with its borders hidden. Walls of fire up both sides (Chapter 2's
  Snowgrave snowflake pillar, its spawn/rise/twist/mirror code, made of fire, three columns a side) that burn if you go in;
  heat raining down (Snowgrave's bg_snowfall layers, tinted) over a deep red wash. Titan Spawns crawl out of the fire
  (hidden behind it until they're out), burning, 2.6x big but slow (0.6x speed, up to 1.25x the longer you last); at the end eight come out and burst one after
  another; then Ralsei lets it melt (the walls drip and go out, the dark lifts). After the ult any hit on either of them
  is lethal and ends the fight (both left on 1 HP).
