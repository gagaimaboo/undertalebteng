# DT Chapter 2: Even Stronger

A DELTARUNE Chapter 2 mod: the weird route, but the whole Cyber World, and Noelle is with you from the start.

It ships as a **patcher**, not a modded `data.win`. It edits your own copy of Chapter 2 by matching code
*content* (not byte offsets), so it works across game versions. Tested on DELTARUNE 1.49.

## Install

Two ways:

**A. Standalone zip** (`DT_Even_Stronger_vX.zip`, built with `./make_zip.sh <DELTARUNE folder>`): unzip anywhere and run
`DELTARUNE.exe`. It boots straight into the modded Chapter 2 (no launcher). It saves to
`%LOCALAPPDATA%\DELTARUNE_EVEN_STRONGER`, so your real install and saves are untouched. The zip holds game files,
so it's for your own use; it's never committed here.

**C. xdelta patch** (`DT_Even_Stronger_xdelta.zip`, built with `./make_xdelta.sh <DELTARUNE folder>`): a patch for
Chapter 2's `data.win` plus the `even_stronger` folder the mod loads music and art from. Apply it with Delta Patcher (or
any xdelta tool) and copy the folder next to `data.win`; the zip's README has the steps. Everything borrowed from the other
chapters is already inside the patch, so only Chapter 2 is needed. It fits one exact `data.win` (the README lists its MD5),
so it's tied to one DELTARUNE version; the patcher below works across versions.

**B. Patcher**, which modifies your installed game:

1. Put `EvenStrongerPatcher.exe` in your DELTARUNE folder (next to `DELTARUNE.exe`) and run it.
   (Or drag the DELTARUNE folder onto the exe.)
2. Start Chapter 2 on a **new file**.

The patcher backs up the original as `chapter2_windows/data.win.even_stronger_backup`. Running it again re-patches from
that clean backup. To uninstall run `EvenStrongerPatcher.exe --restore`.

The Titan Spawns come from your own Chapter 4 the same way (Chapter 4 has to be installed too). Susie and Ralsei's fight borrows from your own Chapters 1, 4 and 5 too (Susie's Chapter 1 axe, Gerson's green-soul shield and spears, Chapter 5's purple soul), so a full DELTARUNE install is needed. The Roaring Knight's sprites and sounds come from your own Chapter 3, so Chapter 3 has to be installed next to
Chapter 2 (it is in any full DELTARUNE install).

If a game update moves something the mod hooks into, the patcher still finishes. It prints a warning for each hook
it couldn't place, so send that list over.

## What's in v0.1

- **Opening:** no Susie. A cold open on black, then the library:
  - Noelle doesn't notice you at first.
  - Susie texted her "lol". Berdly has a "prior engagement".
  - The project needs a local legend. She almost says the forest, then takes it back.
  - Her dad is still in the hospital. She asks if that's weird, and you choose your answer.
  - Then the computer lab door opens, and you both fall into the Cyber World.
- **Queen's entrance** (the vanilla scene-9 room, rewritten for Noelle):
  - Queen comes to look at the two unregistered Lightners. She finds "something very cold" in Noelle's code and wants her as a peon.
  - Kris steps in, and she wires the two scared locals into Werewires.
  - Her screens show what she's talking about: her name, stick-figure kids, Noelle's face and a "?" when she zooms in, a robot face for the peon offer, UH-OH when she's turned down.
  - **After the fight:** if you killed them, Queen comes back in person to a field that's "Simply: Not There Anymore" and warns the whole city ("Do Not Engage... And Raise Your Guard"). Her screens go from "?" to static to UH-OH with Kris's and Noelle's faces. Noelle talks about the ice, or about your sword.
  - If nobody died, she leaves bored.
- **Warned:** every enemy shows "(Warned)" next to its name, the label from Ralsei's Warn act in Chapter 1.
- **FIGHT:** Kris always MISSes. Noelle's FIGHT barely scratches and can never land the kill.
- **No mercy:** every enemy's ACT list is just Check, X-Slash and Slashrush. The enemy's own mercy acts and everyone's S/N-Actions are gone. Spamton NEO keeps his own list.
- **Abilities:**
  - **X-Slash** (Kris, 25% TP): Spamton NEO's X-Slash, on every enemy.
  - **Slashrush** (Kris, 80% TP): mash Z, every press is a slash, up to 12 hits.
  - **IceShock** (Noelle): unchanged.
  - **FrostNova** (Noelle, 60% TP): a giant snowflake forms, splits, gets thrown down and rains on every enemy.
- **Kills are real:**
  - Ice kills freeze, using the game's own frozen enemies.
  - Slash kills use `obj_deathanim`, the same death animation Chapter 4 uses for Titan Spawns.
  - Every kill feeds the real "Noelle became stronger" level-up.
- **Enemies:** +20% HP, and their attacks run 5% faster.
- **Pain:** the first ability you ever use asks first.
- **Battle text:** the box text in every battle is only "Hold.", "Its burning.." or "You are filled with power." (a new one each turn). Action results and victory text are unchanged.
- **Cyber Field:**
  - The music is slowed, and it's gone once every enemy is dead.
  - Most NPCs are gone, like the hacker guy.
  - Noelle freezes every puzzle before you can move on. The screen fades to black while she does it, and the puzzle comes back frozen like the frozen enemies in the overworld.
  - In the Virovirokun ring room, the rings stay up, frozen. They don't turn to face Kris or shoot anymore.
  - The arcade machine only says "WHY AREN'T YOU MOVING ON?", then shuts off like an old CRT.
  - Noelle rides the teacups too, with her own teacup sprites.
- **Sweet Cap'n Cakes:** once they hear everyone's "...gone", the weird route's hidden track (d) plays, and the fight itself uses Berdly's weird-route theme (their attacks still keep the beat of their own song, playing silently). After a few turns of slashing, Kris snaps. The music cuts out, everything goes red and everyone turns into black silhouettes. Kris swings where he stands, slowly at first, then faster and faster until it's a blur. Each of the trio takes 13 hits, one after another, and turns to dust. The fight pays out its EXP and D$ like a normal win. The stage is empty afterwards and the mansion's weird-route music plays.
- **Their shop:** nobody's behind the counter, like Undertale's empty shops. Take / Steal / Read / Exit, everything is free, and the music crawls. New stock:
  - **CDDonut** (replaces the CD Bagel): heals 110 HP.
  - **DJMeal:** heals the whole team 50 HP.
  - **RhythmTension:** two uses in battle, 65% TP and then 35% TP.
  - **RampageGuitar:** weapon for Kris or Noelle, +5 ATK +2 DEF. It reminds Noelle of Dess.
  - **FrozenDrop:** armor for Noelle only, +3 MAG +2 ATK.
  - (The shop no longer crashes when it previews gear with Noelle in the party.)
- **Noelle changes:** after her first kill (not counting the opening Werewires) she uses her weird-route sprites. From the knight fight on, she switches to new late-game sprites (her whole battle set and her Light World walk), and she never goes back to her normal-route battle sprites.
- **Boot intro:** the wireframe Queen on the title screen freezes over mid-laugh and shatters into ice instead of exploding.
- **The CYBERPEDIA:** no Ralsei to write in it. Queen rewrote every article: a WANTED page on Kris (how their fights really work) and a MISSING page on Noelle (with hints toward her two secret rings).
- **Save points count what's left**, like Undertale's genocide route: "* 22 left." for the regular enemies still alive in that area (Cyber Field, the city, the mansion; story and boss fights don't count). Once the area is empty: "* Determination."
- **Save point:** there's one right before the rollercoaster, in the last teacup room by the coaster's door.
- **Rollercoaster:** Kris and Noelle ride alone, and Noelle rides her own ice sleigh. Queen cancels her capture plan and brings backup instead: Berdly.
- **Berdly's car fight:**
  - Berdly has his weird-route sprites, in the cutscene and in battle. He rides in to the weird route's hidden track (d), and his weird-route theme starts when the fight does.
  - He has 9999 HP: he takes damage, but he can't be killed before the knight shows up.
  - Three turns in, he says you'll never hurt anyone else and throws a tornado at the karts. Then the music cuts, the screen goes black under Chapter 3's low knight cuts, and the Roaring Knight's slash hits him: SWOON. A few last words, then he dies like an Undertale monster: he's a Lightner, so no Darkner dust. His sprite is eaten from the top and drifts up as white specks, to Undertale's own vaporize sound. His kart rolls on empty.
  - Killing a Lightner is worth more than any Darkner: "Your LOVE increased." Kris goes to LV 3 (the POWER menu, the save menu, the save file and the light world all show it) with a level's worth of HP. Noelle froze him first, so she's in on it too: LV 2.
- **The Roaring Knight:**
  - It rolls in along the track as a ball and never says a word. Noelle talks to Kris, and you answer her through two choices.
  - Then it roars and draws its sword, with Chapter 3's own sprites and timing.
  - The fight plays "Nuzlocke". It has 9500 HP. Party damage is 20% lower and FIGHT another 3% lower, so abilities are the way to hit it. At 50% HP it's caught off guard.
  - Every attack Chapter 3 coded for the knight but never uses (Swordslash, the old sword tunnel, the X attacks, the under-box swords, the combination attack, falling swords, diagonal bullets, the extra tracking-sword mixes and the knight lines) comes in every other turn.
  - **HoldBreath** is back as Kris's ACT, and it stacks: the first one speeds the SOUL up like in Chapter 3. The second has Kris smile and push through for even more speed. Both play Chapter 1's Red Buster / Dual Heal SOUL shine.
  - **Rematch:** if it beats you and you come back to the coaster, there's no Queen or Berdly. The knight is already on the track with its back turned, like in Chapter 3. Its eye glints, it turns around and droops, then it reaches for Noelle's power with Chapter 3's beam. The beam freezes over like a frozen enemy and shatters, and it draws its sword.
  - It flickers like at the end of the Chapter 3 fight, but there's no swoon this time: Kris cuts it down for real with a plain slash from his kart.
- **BlackKnife:** the knight's sword, the point of no return.
  - +20 ATK, +3 DEF, and it hits with Chapter 3's BlackShard slash.
  - **InTheDark:** the party takes 5% less damage in boss and miniboss fights and 2% less everywhere else.
  - Kris's FIGHT works again (about 180 on a good hit), and Noelle's FIGHT does its full vanilla damage from here on.
  - X-Slash becomes **SWOON** (100% TP, about 750 damage, scales with ATK): the Roaring Knight's swoon. The screen goes black, one white slash, the low cuts, the big hit and a red SWOON.
- **Noelle's secret rings** (both past the ThornRing, both optional):
  - **ToxicRing** (+16 ATK, +16 MAG): Spamton sells it for 500 after his city fight. His shop stays open even if you killed him, unlike vanilla. It slowly poisons Noelle in battle (worse than the ThornRing) and cuts her ice spells' TP cost to 40%. Her magic turns **acid**: her spells glow green, and whatever they kill melts into a bubbling puddle instead of freezing.
  - **BloodRing** (+22 ATK, +24 MAG): once Berdly is dead, the weird route's path north of his city alley opens. The ring is caught on the ladder of the manhole at the end (the manhole itself leads nowhere in the mod). It drains Noelle harder still and cuts ice spells to 25% TP. Every kill gives her back a fifth of her HP. Her magic turns to **blood**: her spells glow red, and her kills turn to dust like Kris's, never frozen.
- **FIGHT kills:** a kill with Kris's or Noelle's FIGHT gets the same death as an X-Slash kill.
- **Into the city:**
  - Noelle climbs out of the trash with you.
  - At the split nobody leaves.
  - In the alley where vanilla Noelle joins, Queen comes looking for Berdly, sees who's standing there, and backs away. Slowly.
- **Queen's battery acid scene:** mostly vanilla, with new lines. She's drunk at the bar waiting for Berdly to call, still throws her glasses, walks over the shards and talks about her frozen city full of dust. Noelle's box disguise, the arcade machine and Berdly's statue are gone. Then Kris draws the sword, and Chapter 1's "Never better." music creeps in, slightly slowed. Queen backs off and Kris keeps sliding after her. At the last step he swings and misses, and Queen runs on ahead.
- **Queen's car:** Queen and Berdly never show up. Her car is just parked there, empty, so Kris and Noelle take it. The road is empty: no traffic, no cars to dodge, no radio, only the wind. Noelle talks the whole way about how easy all of this feels. At the crossing they leave the car, and Noelle stops: she's feeling guilt, she thinks Kris is trying to get her out of "this simulation", and you answer her (Exactly / Please stop). Then the weird route's sting plays: from here on, she isn't holding back anymore. They go on together on foot.
- **Spamton's alley:** he climbs out of the dumpster, sees what you've done to the city, and decides Noelle's ice is the only thing left worth selling. You say no. After the fight he still gets away, laughing, swearing he'll be a BIG SHOT. Noelle: "They always come back to us. Don't they, Kris?"
- **Queen's car, again:** the scene cuts straight to the crossing. The road is empty, with no traffic left anywhere. Queen's car rolls up with nobody driving it, and Kris and Noelle take it over the bridge. Halfway across, everything goes black and "flashback_excerpt" starts. Kris talks. Not to Noelle: to you. They ask why you keep doing this: moving them, using Noelle, killing everyone you see. You answer three times. The last question has a third answer, "Who do you think you are.": Kris stops fighting you, promises to do everything you make them do, and the music doesn't fade out, it just stops. Then the light comes back and Noelle asks why Kris went so quiet. At the other end the car explodes. "Good. We don't need it anymore."
- **Titan Spawns** (copied from your own Chapter 4 at patch time, like the knight from Chapter 3): they replace the city's later encounters (the big plaza past the crossings, the traffic lights and the street after the ball game) and roam there in the overworld. Their battle is Chapter 4's: its dark-shape, red-shape and centipede attacks, the darkness, **Brighten**, and **BANISH** for 160% TP (it counts as a kill). Kris keeps X-Slash and Slashrush in the ACT menu next to them. On the first car ride, they drift across the road and you run them over.
- **The city:** it plays as vanilla's own weird route. Kills count the same as freezes for its events.
  - Every car on the roads is frozen in place, drawn like the frozen enemies in the overworld, and so is the big traffic jam by the crosswalk. Nothing new drives in. You can walk right past them, and Noelle isn't scared crossing the roads anymore.
  - The carnival's cotton candy stand is empty.
  - The mouse puzzles: there are no mice and nothing blocks the way. Stepping on a switch only gets "But nobody came."
  - The third mouse room comes up already solved, the way the weird route leaves it: the puzzle and its tower are frozen solid, no platform falls, and the way out is open.
  - It snows under a dark blue filter, both taken from Chapter 3's snowing green room.
  - The music is slowed to a quarter of its speed.
- **The carnival:** Queen isn't there. Kris takes the prize off the empty stand and opens it early: a chewed paper crown. Noelle freezes it on Kris's say-so and Kris tosses it aside.
  - Susie and Ralsei catch up. They recognise the faces from the screens, but Susie shrugs it off (Queen's just scared they'll seal the Fountain), and they join the party... the jingle starts normal and slows right down.
  - A little way on, Kris shakes. Black. Then everything's red and everyone's a black silhouette, and there's one choice: **Proceed.** (the other one only asks again). Kris cuts Ralsei five times and he goes down.
  - The light comes back with GALLERY. Susie's axe catches Kris (the damage carries into the fight), Kris misses her, she goes for a Rude Buster, and it cuts to black: Noelle's ice, Susie's grunt, a slash. Both of them on the floor. They talk, get back up, and the fight starts.
- **Susie & Ralsei** (replaces the early Queen fight): 19 attacks. Susie first (her axes, Gerson's green-soul shield and spears from your own Chapter 4, rude busters, Chapter 5's purple soul), then Ralsei once she's down (fire, his song, Titan Spawns and the bright soul from Chapter 4), then Susie gets back up for a barrage, then Ralsei's ult. After the ult, any hit on either of them ends it: Ralsei dies (`obj_deathanim`, like every kill here), Susie drops her axe.
  - "Who do you think you are." makes the whole fight faster and tougher.
  - FIGHT works in this fight. The ToxicRing and BloodRing are heavily nerfed here (most of their ATK/MAG is gone and ice spells cost almost full price).
  - A game over brings you straight back into the fight.
  - Afterwards Susie is left on the ground, and Kris and Noelle move on. Berdly's city scenes are skipped.
- **City music:** the city and the trash zone play the alternate Cyber City track.
- **Battle theme:** regular encounters play Chapter 3's **Vapor Buster** instead of the normal battle music. Bosses keep theirs.

## Credits

- Berdly's death: Undertale's monster vaporize effect and sound (Toby Fox), ported from the Undertale decompile.
- Roaring Knight fight: "Nuzlocke" by **wd gaster (photons_negative)** and **audacitation**. Go check them out, they make some very good fan tracks!
- Susie & Ralsei fight: "vs. susie (arrangement)" by **rundown**.

## Building

Needs the .NET 10 SDK and git. `./build.sh` clones UndertaleModTool 0.9.2.0 into `.utmt/`.

```
./build.sh            # dev build -> patcher/bin/Release/net10.0/
./build.sh publish    # dist/EvenStrongerPatcher.exe (self-contained, Windows x64)
```

Layout:

| Path | What it is |
|---|---|
| `gml/` | New scripts and objects, named like UTMT code entries (`gml_Object_obj_x_Step_0.gml`) |
| `patches/*.es` | Anchored edits to the game's own code (`@@ entry` / `@find` / `@after\|@before\|@replace\|@prepend\|@append` / `@end`). Indentation and blank lines are ignored when matching. |
| `music/` | The mod's own music. It ships inside the exe and is written to `chapter2_windows/even_stronger/`. `snd_init` swaps it in whenever an encounter asks for `battle.ogg`. |
| `objects.txt` | Object flags (persistent, depth) |
| `assets.txt` | Sprites and sounds borrowed from Chapter 3 (the Roaring Knight, SWOON, the BlackShard slash). They're exported from the player's own install at patch time to `chapter2_windows/even_stronger/` and loaded at run time. |
| `patches/test_harness.es` + `gml/*_es_test.gml` | Dev-only test harness, compiled only with `--test` |

Dev loop: `EvenStrongerPatcher <clean data.win> --mod . --out <test data.win> --test`. The test build reads
`es_test.txt` from the save folder and plays it back: key presses, waits, warps, battles and in-game screenshots.
