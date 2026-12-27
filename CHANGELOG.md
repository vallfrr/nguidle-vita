# Changelog

## [Unreleased]

## [0.2.16] - 2026-12-27

- Use engine `v0.12.42`: AutoAdvance of Basic Training now works during time away: the next skills open and train as they would with the game left open.

## [0.2.15] - 2026-12-24

- Use engine `v0.12.41`: time away (a sleep or a closed game) now pays the augments what the running game pays, as in the browser: no free level, and an augment no longer stands still when the gold is short.

## [0.2.14] - 2026-12-24

- Use engine `v0.12.40`: the list of offline gains scrolls to its end, the Adventure log keeps its frame and its light background at every scale, and the credits of the title screen stay off the frame.

## [0.2.13] - 2026-12-24

- Use engine `v0.12.39`: at the 100 % scale, the Adventure log fills its frame, the MacGuffin bonuses scroll and the Item Daycare no longer shows a stray scroll bar, and thin border lines are drawn whole.

## [0.2.12] - 2026-12-24

- Use engine `v0.12.38`: with numbers written in words, the totals of Gold Diggers and the HP of the player column stay on one line, off the edges.

## [0.2.11] - 2026-12-24

- Use engine `v0.12.37`: a long list of MacGuffin bonuses scrolls with the right stick, and the Item Daycare no longer shows the scroll bar of the list behind it.

## [0.2.10] - 2026-12-24

- Use engine `v0.12.36`: a long list of Equipment Bonuses in the inventory scrolls with the right stick, and each value of Misc. Stats stays next to its label.

## [0.2.9] - 2026-12-24

- Use engine `v0.12.35`: the scroll bar of a page that does not move (Learn, Challenges, Stat Breakdowns) no longer disappears, and the side buttons of the Info and Beards pages stand off the frame.

## [0.2.8] - 2026-12-24

- Use engine `v0.12.34`: the texts of Learn start at their top with their first line whole, a page with nothing to read shows no scroll bar, and the crown of a boss no longer covers its name.

## [0.2.7] - 2026-12-23

- Use engine `v0.12.33`: long texts scroll to their end, each tab opens at its top, and the rows of the Steam achievements are evenly spaced.
- Fix version 0.2.6 slowly losing video memory while it stayed open (about 6 MB per hour): vitaGL now releases its buffers on the display thread instead of a separate thread that could forget some of them.

## [0.2.6] - 2026-12-23

- Use engine `v0.12.32`: titles and texts keep room around them on every page, and the screen shown after an absence costs less than half as much to draw.
- Pictures and fonts are read on the third core: the Bottomless Pit no longer holds the game for a third of a second when it opens, and pages open 5 to 10 % faster.

## [0.2.5] - 2026-12-23

- Use engine `v0.12.31`: with hacks, augments, blood magic, wishes and every NGU at work, a very late game could fall to 57 % of real time; it now keeps more than 80 %. A game opened after a long absence with hacks running opens up to three times faster.

## [0.2.4] - 2026-12-23

- Use engine `v0.12.30`: a late game is lighter on every page. With every NGU running it could fall to half of real time; it now keeps 95 % or more. Save Game and Load Game open four times faster when the slots are used.

## [0.2.3] - 2026-12-23

- Use engine `v0.12.29`: the achievements page opens at once (it stopped the game for a third of a second), and the title starts on Load Game when a slot is used and there is no autosave.

## [0.2.2] - 2026-12-23

- Use engine `v0.12.28`: the d-pad and the stick go where they point on every page, each page opens on the control one comes for, circle returns to the page one came from, and pages open faster (45 ms on average instead of 136). A save in Sadistic keeps up with real time. The game is saved three seconds after the last press.
- The console's start picture stays on screen while the game loads (about 8 seconds), instead of a plain dark screen.
- A quick press during a long frame (a page that opens, a heavy save) is no longer lost: every sample the console took since the last frame is read.
- When the game data is missing or damaged, a message says what to copy and where, instead of a red screen.
- On the charger the game goes on when the screen turns off, instead of being put to sleep: it plays alone. On battery the console sleeps as before, and the time is caught up on waking.
- Published files carry a signed proof of where they were built (`gh attestation verify <file> --repo vallfrr/nguidle-vita`).

## [0.2.1] - 2026-12-23

Version 0.2.0 was built but not published.

- Fix: every 15 or 30 minutes the game stopped for 1.3 to 4.4 seconds, when it boosts and merges items by itself.
- Use engine `v0.12.26`. The game keeps its real speed on every page (it could fall to 64 %), opens in a fraction of the time, holds for about 0.1 s at an autosave instead of 0.2 to 0.34 s, and announces a save that cannot be written. Every page was laid out again for the screen, every control is reached with the d-pad, and the texts name the console's buttons. The previous `ngu.pak` still works; one prepared again is smaller and opens faster.
- The right stick scrolls (no free cursor), and the scale is 100, 110 or 120 %.
- `tools/vita-trace.py` reports the game's speed against real time and `tools/vita-budget.py` fails under 99 % (scenario `speed`). New scenario `menus` captures every page. `tools/vita-cycle.sh` drives two consoles, stops when the test save is not uploaded, and downloads a cut screenshot again.
- The Linux preparation program is packed by a fixed, verified version of `appimagetool`, and the repository check refuses a player's save or profile database.
- Console mode on the console (M5): the host hands the raw buttons and sticks to the engine (`ngu_gamepad`), which decodes them. The mode is always on, scale 120 % by default (Settings, page 2), Start opens Settings, Select opens Info 'n Stuff, triangle shows or hides the information, square is the right click, R held gives the game's keyboard shortcuts (R + L changes the page of the adventure skills), a number pad in the game's style replaces the system keyboard for numbers, the 4G's Sellout Shop button is in Info 'n Stuff, and the tutorial prompts show the buttons. Engine `v0.12.8`. The build option `NGU_VITA_SLICE_MS` (milliseconds of game simulation per display frame, 0 = off) is available for measurements.

## [0.1.4] - 2026-11-27

- The LiveArea shows no start button frame: the NGU IDLE logo (white with a black outline) is a clickable item that starts the game (style `ad0`, `target psla:eboot`, as in other working packages). Use engine `v0.12.4`: the time a console was asleep is applied without the "You were offline" screen.
- LiveArea art: the bubble icon (the game's yellow-framed logo), the start button (the Steam logo without background, white letters with a black outline) and a launch picture (`sce_sys/pic0.png`, the main menu picture at 960x544). `deploy.sh` uploads the package to `ux0:data/nguidle/nguidle.vpk`, installs it and removes it again, so the data folder holds only the game data, the saves and the log.
- Use engine `v0.12.3`: when the console comes out of sleep (or the game was suspended), the time away is applied as the game's own offline progress, like after closing and opening the game. Measured on the console: 81 ms (the maintainer's PC save) to 309 ms (late-game state, a year) with the scenario `scenarios/away.txt` (`<tick> away <seconds>`); not yet tried with a real suspend.
- Use engine `v0.12.2`: float arithmetic and `GetComponentInChildren` behave like the original game (found by comparing with it), offline progress is tested against it. The engine no longer converts old internal-format Vita saves (nobody used that format), so the README section about them is removed. Measured on the console (`tour`, 444/222 MHz): 59.9 FPS, work per frame p99 48.4 ms against 48.6 ms before, no crash; the game data was prepared with `ngu-prepare vita`.
- Use engine `v0.11.4` (the preparation program uses the game's own sprites, a system folder dialog, fixed window sizes, the system dialog for the output folder and installs itself with a desktop shortcut). The data folder is now `ux0:data/nguidle` and the VPK `nguidle.vpk`, matching the `nguidle` folder written by the new `nguidle-prep` program. Add the release workflow that builds the VPK and `nguidle-prep` for Windows, Linux and macOS.

## [0.1.0] - 2026-11-26

- Use the game's main menu picture as the LiveArea background.
- Use engine `v0.10.0`. The host calls `ngu_set_host_tuning` before `ngu_init` (the engine no longer compiles differently for the Vita), and the benchmark profile uses `NGU_SAVE_DIR` and `NGU_PROFILE`. The legacy save converter is now `legacy-save` / `convert-legacy-save`.
- First reproducible measurements of the `tour` scenario (59.9 FPS, p99 work 48.6 to 50.9 ms) and their reference in `perf/`.
- Add versioned performance budgets (`budgets.json`), `tools/vita-budget.py` to check a measurement against them and a baseline, and `meta.json` written by `tools/vita-cycle.sh` so every figure states its commits and configuration.
- Use engine `v0.5.0`; document the engine's C ABI contract in `engine_api.h`; add `AGENTS.md` and relate this port to the engine's port template.
- Use engine `v0.3.0`, including the reference-tested random sequence corrections. Vita performance after the Cooking UI correction has not yet been measured.
- Publish texture queue state before handing uploads to the renderer.
- Give logic and rendering their own benchmark sample counts and report dropped log lines.
- Pin the engine to `v0.2.0`.
- Add local and GitHub host compilation checks with VitaSDK and C warnings enabled.

- Pin the static library build to the engine's `v0.1.0` source revision.
- Own the Vita benchmark and screenshot tools in this repository.
- Retire the bundled Hello prototype. Its source remains in Git history.
