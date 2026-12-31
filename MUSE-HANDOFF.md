# Alpha Sapphire HD menus: build handoff

For Garrett's iPhone. Stars Deluxe's redrawn menus (the ones Ultra Sun has), now for
Pokemon Alpha Sapphire. **Stars app first. Manic is only the backup.**

**State:** the patch applies cleanly to Stars Deluxe v0.2.4 and its tests pass. It has
NOT run in an emulator, on a phone, or on GitHub yet. The first build and the first
start are the real tests.

## Muse: build it

1. Make a new **private** repo on Garrett's GitHub account.
2. Push everything in this kit, including the hidden `.github` folder.
3. Open **Actions**. "Build Alpha Sapphire HD menus" starts by itself.
   If it doesn't, run it by hand (Run workflow).
4. When it is green, download the artifact **AlphaSapphire-HD**.
   Ignore `patched-source` and `plugin-only`.
5. Give Garrett the file `1-Stars/stars-sapphire.starsmod`.
   Keep `2-Manic-backup` for later. He only needs it if Stars doesn't work.

If "Install libctrpf and 3gxtool" fails, that package server was down: re-run the
failed job. For any other red step, send Opus the last 40 lines of that step.

Rules:
- No ROMs, saves, game code, keys or credentials in the repo, Actions or chat.
- Keep the repo private. No release or public post without Garrett's OK.
- Don't change the numbers in the patch. If they don't match the game, the menus just
  stay off.

## Garrett: put it on the phone (Stars app)

**Copy your save first.** These menus really move Pokemon and use items. If you have
an Alpha Sapphire save already, export it and keep the copy outside the app.

1. In the Stars app, add your Alpha Sapphire game with **+**.
   **Don't add the 1.4 update.** The menus only work with the cartridge version.
2. Save `stars-sapphire.starsmod` to the Files app.
3. In Stars, open **Mods**, tap **+**, pick the file. Make sure it is turned on.
4. Start Alpha Sapphire and load your save.
5. Press **X**.

**STOP.** Which one do you see?
- **The new blue menu:** good, go on.
- **The game's own X menu in a small window:** the HD part stayed off. Send the log (below).
- **Nothing at all:** the mod isn't on. Check step 3.

Then try these, in this order:
1. Pokemon: move two of them, then move them back.
2. Use one Potion on a hurt Pokemon.
3. Give an item, then take it back.
4. Look through Bag, PC Boxes and Pokedex.
5. Save. Close the game, start it again, check that everything is there.
6. One wild battle.

**STOP.** If anything is missing or wrong after step 5, don't save again. Put your
copied save back and tell Opus.

| Button | What it does |
|---|---|
| X | HD menu |
| Y in the menu | Save |
| START in Pokemon, Bag or Pokedex | the game's own version of that screen |
| SELECT in PC Boxes | list of all boxes |
| L + R | the game's bottom screen by hand: off, corner, large |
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
| **Battle and map** | **not HD yet.** The game's bottom screen in a window |

Battle and map are missing because the game keeps them in separate files that weren't
in the code file Garrett sent. The module extractor page he got with this kit pulls them out.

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
  `X menu hook: 0` and `names: in`.
- A screenshot of the X menu, and of anything that looks wrong.
- What happened in the six tries above.
