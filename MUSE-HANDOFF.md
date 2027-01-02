# Project Delta (Alpha Sapphire HD): build handoff

For Garrett's iPhone. Stars Deluxe's redrawn menus (the ones Ultra Sun has), now for
Pokemon Alpha Sapphire. **Stars app first. Manic is only the backup.**

**This is 0.16.0, a test build. Branch only: no release, nothing posted.** On top of the start screen build:

- **The region map redrawn in HD:** land, roads, sea lanes, towns, the pointer, your own pin and the zoom button. Roads follow the region's real routes. It follows the game live: what you have visited, the pointer and the zoom.
- **Alpha Sapphire:** the buttons under the map (Places, Pokemon, Trainers, Bases, Berries, back) are HD too. The lists behind them are still the game's own.
- **Pokemon X:** the thin bar under the map is still the game's own.
- **Quick splash instead of the intro:** name and emblem for a moment, while the mod skips the game's intro behind it.
- **Title:** the game's own animated logo, live from your copy, with our sky and project name round it. No logo is in this kit.
- **Lighter start:** the start screen draws far less often and uses smaller pictures.

**Bart:** push this kit to a new branch called `test-0.16.0`, not to main. New: `Gen6MapArt.inc` and new pictures, all inside the patch.

All tests pass on a computer, also in other random orders, and the code compiles for the 3DS. **Not run on a phone yet.**

**Garrett's test:**
1. Start the game: splash, then the title with the game's logo in the middle. A screenshot of the title, please, so the logo can be framed exactly.
2. Leave the title standing for two minutes, then START: it goes to Continue.
3. X menu, Map: move the pointer about, zoom in and out with Y, press B.
4. Alpha Sapphire: tap each button under the map, then back to Places.
5. Fly somewhere.

If the logo is missing, our own painted title shows in its place. Anything odd: a screenshot and `stars-sapphire.log`, please.

## Muse: build the update

Use the **same private repo** as last time.

1. Replace the files in the repo with the ones in this kit, including the hidden
   `.github` folder. The important one is `stars-sapphire.patch`.
2. Commit and push. "Build Project Delta" starts by itself in **Actions**.
3. When it is green, download the artifact **Project-Delta**.
   Ignore `patched-source` and `plugin-only`.
4. Give Garrett the file `1-Stars/project-delta.starsmod`.

If "Install libctrpf and 3gxtool" fails, that package server was down: re-run the
failed job. For any other red step, send Opus the last 40 lines of that step.

Rules:
- No ROMs, saves, game code, keys or credentials in the repo, Actions or chat.
- Keep the repo private. No release or public post without Garrett's OK.
- Don't change the numbers in the patch. If they don't match the game, the menus just
  stay off.

## Garrett: put the update on the phone (Stars app)

**Copy your save first** and keep the copy outside the app. Then close the game.

1. Save the new `project-delta.starsmod` to the Files app.
2. In Stars, open **Mods**, tap **+**, pick the file. If it asks to replace the old one, say yes.
   Leave the game and your save alone. Nothing needs deleting.
   It is the same mod under its new name, **Project Delta**, and takes the old one's place. If both are listed, turn the old one off.
3. Check that the version says **0.16.0** and that it is turned on. The file is bigger than last time
   (about 50 MB) because it now holds the pictures of both looks.
4. Start the game and load your save.

**If a battle ever acts up:** press **L + R**. The HD part steps aside and the game's own screen
takes over for the rest of that battle. L + R again brings HD back.

**Test 1: looks and settings.** Press **X**, open **Options**. The first line, **Battle/UI Style**, has the
looks: go through Honeycomb, **Primal Sapphire** and back to Alola Edge, then keep the one you like. Open
Pokemon, Bag and PC Boxes once in Primal Sapphire. Turn on instant text and talk to somebody. Walk around and open X a few times:
the gray bar with the arrow should never show, not even for a moment. Save with **Y**.

**STOP.** Did the save work and the menu look right in every look? If Primal Sapphire shows empty
spots or missing pictures, go back to Alola Edge, send a screenshot and keep playing.

**Test 2: PC Boxes, with a Pokemon you don't mind losing.** X, PC Boxes. **A** picks it up, move,
**A** puts it down. **X** shows its summary, **B** puts it back where it was. Move one inside a box,
one from a box to your party, and one back. Save, close the game, open it again.

**STOP.** Is everybody where you put them? Nobody missing, nobody twice? If anything is off, go back
to your copied save and send the log. Don't keep playing on that save.

**Test 3: one easy wild battle.**
1. Open **POKEMON**, go up and down, press A on one: **Switch, Restore, Summary**. Look at a Summary.
2. Open **BAG**. L and R change the pocket. Use a Potion on somebody who is hurt.
3. Next turn: open BAG again and go back with B. Then throw a ball.

**STOP.** Did the right item get used, on the right Pokemon? If the wrong thing happens even once,
press L + R, finish the battle that way, and send the log.

**Test 4, whenever they come up:** a Pokemon fainting, "Use next Pokemon?", learning a fifth move,
a double battle, a horde, DexNav, Mega Evolution.

| Button | What it does |
|---|---|
| X | HD menu |
| Y in the menu | Save |
| Map in the menu | the game's own map of Hoenn, B closes it |
| START in Pokemon, Bag or Pokedex | the game's own version of that screen |
| A in PC Boxes | pick up, put down. X is the summary, B puts it back |
| SELECT in PC Boxes | list of all boxes |
| L + R | the game's bottom screen (the PokeNav) by hand: off, corner, large. In a battle: HD off or on |
| D-pad, A, B in battle | same as always |
| L, R in the battle Bag | other pocket |
| R at the moves | Mega Evolution on or off |
| C-stick, then ZL | move the pointer on that bottom screen, then tap |

You can also tap the HD menus with your finger.

## What is HD and what isn't

| Screen | |
|---|---|
| X menu, Pokemon, summaries | HD |
| Bag | HD. Everyday medicine and giving items work there. TMs, key items and the rest open the game's own Bag |
| PC Boxes | HD, and you can move Pokemon |
| Options | HD: look, motion, text speed, battle speed, battle effects and style. START opens the game's own |
| Pokedex | HD list. A opens the game's own page |
| Trainer Card, Save | the game's own screen, in a window |
| Battle: FIGHT, BAG, POKEMON, RUN, the moves, Mega | HD, with PP and how effective each move is |
| Battle: party, Switch, Restore, Summary, Bag, item on whom | HD |
| Battle: yes or no, next Pokemon or run, forget a move or not | HD, in the game's own words |
| Battle: choosing a target, which move an Ether is for, which move to forget, "it can't be used" messages | the game's own screen, in a window that comes and goes by itself |
| Triple and rotation battles: the moves | the game's own screen, in a window |
| Map, DexNav, PokeNav, contests, soaring, shops, text boxes, the name keyboard | the game's own screen |
| Skipping cutscenes | not in this version |

Anything the menus don't recognise stays the game's own screen on purpose. HP bars and battle
text on the top picture are still the game's own.

**To get the old battle window back:** put the line `DllBattle = panel` under `[scenes]` in
`stars-sapphire.ini`.

## Smooth as possible

1. Stars, Settings: turn on **Performance overlay**. Speed should stay at 100%.
   Alpha Sapphire itself runs at 30 frames a second. That is normal.
2. Profile: **Balanced**. Turn on **Asynchronous shader building**. Leave **Anti-aliasing (MSAA)**
   and frame generation off.
3. Speed always 100% and you still see dips in big battles? Try **Balanced (60 FPS)**. It gives the
   emulated 3DS a faster processor. This mod has no 60 FPS mode, so the game stays at 30.
   If the speed falls below 100%, go back to Balanced.
4. Heat causes the worst dips: Low Power Mode off, case off, no charging while playing.
5. Small hitches the first time you see a new place or attack are normal and go away.

## Other limits

- Cartridge version only. With the 1.4 update the menus stay off. A save last used
  with 1.4 may not load without it.
- The words Opus added are English only. The game's own names follow the game's language.
- The picture may look about 7% too wide in the Stars app. The camera fix Ultra Sun
  has wasn't found for this game yet.
- In Manic the same menus appear, but drawn at the game's own low resolution.

## The menu button at the top

**Stars app from TestFlight:** a mod can't change the app itself, so the button stays
there. Two ways around it:

- *Easiest:* ask the app's maker. Text to send:
  > Could the ☰ button on the iPhone game screen hide itself after about 3 seconds, also
  > with a controller connected? A swipe down from the top edge or a long press there
  > could bring it back.
- *Optional:* in Actions, run "Optional - Stars app with a hiding menu button" by hand.
  It takes the public beta.26 app and makes `Stars-hiding-menu-button-unsigned.ipa`:
  the button hides after 3 seconds and comes back with a swipe down from the top edge
  or a half-second press there. Sideload it like the others.
  - It should install as a **second** app beside the TestFlight one, with its own games
    and saves. It uses one of the 3 free sideload places.
  - **If the installer wants to replace or delete the TestFlight app: STOP.** Cancel.
  - Do this only after the menus work in the normal app.

**Manic:** apply `manic-backup/manic-menu-autohide.patch` to the source of the build
that already loads plugins, then build it the same way as before:

    git apply --check manic-menu-autohide.patch && git apply manic-menu-autohide.patch

It was made for ManicEMU commit `3a65aa1898a61c089217ae1d0ef448a4919834d2` and has not
been compiled. If `--check` complains, stop and send Opus the message. Keep the bundle
ID exactly `com.aoshuang.manicemu.7X8TVQ2FDJ` so it installs over the old one.

## Backup: Manic

Only if Stars doesn't work.

1. In the Files app, open Manic's `luma/plugins/000400000011C500` folder.
   (Make it if it isn't there. The Ultra Sun folder `00040000001B5000` sits beside it.)
2. Put `usum-onescreen.3gx` from `2-Manic-backup` in it. If the older one-screen
   plugin is there, **replace** it. The name is the same on purpose.
3. Check that the 3GX plugin loader and New 3DS mode are on, then start through
   StikDebug like always.
4. While a game runs: Secondary Screen, Position, **Hidden** removes Manic's own
   second screen.

## Send back

- `stars-sapphire.log` from the top of the emulator's SD folder. Good lines are
  `X menu hook: 0`, `names: in`, `gen6: a battle's answers: ...`, `order: done`, `battle: party`
  and `battle: bag`. If it says `battle: the game's own Bag`, please send it: that is the one
  place where the new Bag gives up and hands over.
- A screenshot of a battle, and of anything that looks wrong.
- What happened in the four tests above.
