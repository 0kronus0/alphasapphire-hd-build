# Alpha Sapphire HD menus: build handoff

For Garrett's iPhone. Stars Deluxe's redrawn menus (the ones Ultra Sun has), now for
Pokemon Alpha Sapphire. **Stars app first. Manic is only the backup.**

**State of 0.2.0:** 0.1.0 runs on Garrett's phone. New here: Save works like pressing the
game's own Save button, and battles have the HD buttons. The tests pass, but **0.2.0 has
not run on a phone yet.**

## Muse: build the update

Use the **same private repo** as last time.

1. Replace the files in the repo with the ones in this kit, including the hidden
   `.github` folder. The important one is `stars-sapphire.patch`.
2. Commit and push. "Build Alpha Sapphire HD menus" starts by itself in **Actions**.
3. When it is green, download the artifact **AlphaSapphire-HD**.
   Ignore `patched-source` and `plugin-only`.
4. Give Garrett the file `1-Stars/stars-sapphire.starsmod`.

If "Install libctrpf and 3gxtool" fails, that package server was down: re-run the
failed job. For any other red step, send Opus the last 40 lines of that step.

Rules:
- No ROMs, saves, game code, keys or credentials in the repo, Actions or chat.
- Keep the repo private. No release or public post without Garrett's OK.
- Don't change the numbers in the patch. If they don't match the game, the menus just
  stay off.

## Garrett: put the update on the phone (Stars app)

**Copy your save first** and keep the copy outside the app. Then close the game.

1. Save the new `stars-sapphire.starsmod` to the Files app.
2. In Stars, open **Mods**, tap **+**, pick the file. If it asks to replace the old one, say yes.
   Leave the game and your save alone. Nothing needs deleting.
3. Check that the version says **0.2.0** and that it is turned on.
4. Start the game and load your save.

**Test 1: Save.** Press **X**, then **Y**. Finish the save the way the game asks.
Close the game, start it again.

**STOP.** Is your progress there?
- **Yes:** go on.
- **No, or it hangs on the save screen:** turn the mod off, save with the game's own menu, and
  send Opus the log.

**Test 2: one wild battle.** You should see FIGHT, BAG, POKEMON and RUN on the right.
Pick FIGHT, look at the moves, use one. Open the Bag once and go back.

**STOP.** If the buttons are missing or don't match what the game does, press **L + R**: that
brings the old small window up. You can finish the battle with it. Then send the log.

**Test 3, whenever they come up:** a DexNav battle, a horde, a double battle, Mega Evolution,
learning a fifth move, a Pokemon fainting.

| Button | What it does |
|---|---|
| X | HD menu |
| Y in the menu | Save |
| START in Pokemon, Bag or Pokedex | the game's own version of that screen |
| SELECT in PC Boxes | list of all boxes |
| L + R | the game's bottom screen by hand: off, corner, large |
| D-pad, A, B in battle | same as always, the HD buttons follow |
| R at the moves | Mega Evolution on or off |
| C-stick, then ZL | move the pointer on that bottom screen, then tap |

You can also tap the HD menus with your finger.

## What is HD and what isn't

| Screen | |
|---|---|
| X menu, Pokemon, summaries | HD |
| Bag | HD. Everyday medicine and giving items work there. TMs, key items and the rest open the game's own Bag |
| PC Boxes | HD, **only to look**. Move Pokemon at a real PC, in the window |
| Pokedex | HD list. A opens the game's own page |
| Trainer Card, Options, Save | the game's own screen, in a window |
| Battle: FIGHT, BAG, POKEMON, RUN, the moves, Mega | HD, with PP and how effective each move is |
| Battle: Bag, party, choosing a target, yes or no, forgetting a move | the game's own screen, in a window that comes and goes by itself |
| Triple and rotation battles: the moves | the game's own screen, in a window |
| Map, DexNav, PokeNav, contests, soaring, shops | the game's own screen, in a window |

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
  `X menu hook: 0`, `names: in`, `order: done` and `battle: command`.
- A screenshot of a battle, and of anything that looks wrong.
- What happened in the three tests above.
