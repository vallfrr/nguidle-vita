<p align="center">
  <img src="docs/img/logo.png" alt="NGU Idle" width="100%">
</p>

# NGU Idle for PS Vita

NGU Idle on the PS Vita, with every menu playable with the buttons and the texts enlarged for the small screen.

It runs the original code of **your own copy** of NGU Idle with [nguidle-rust](https://github.com/vallfrr/nguidle-rust).

**[Download the latest release](https://github.com/vallfrr/nguidle-vita/releases)**: the VPK for the PS Vita and the data preparer for Windows, macOS and Linux.

Other versions: [PC](https://github.com/vallfrr/nguidle-rust) · [Web](https://github.com/vallfrr/nguidle-web)

**On this page:** [What you need](#what-you-need) · [Install](#install) · [Controls](#controls) · [Saves](#saves) · [Status](#status) · [Problems](#problems) · [Build from source](#build-from-source)

## What you need

- A hacked PS Vita (HENkaku/Enso) with [VitaShell](https://github.com/TheOfficialFloW/VitaShell), and about 50 MB free on `ux0:`.
- `libshacccg.suprx` in `ur0:data/`, from your own Vita. [ShaRKF00D](https://github.com/Rinnegatamante/ShaRKF00D) installs it. If you already play other ports, you probably have it.
- [NGU Idle on Steam](https://store.steampowered.com/app/1147690/NGU_IDLE/) (free), version **1.260**. No other version works.

The **Windows** version of the game is needed, on every system. On Linux, install it with Steam and Proton. On a Mac, copy the `NGU IDLE` folder from a Windows PC, or install it with CrossOver.

## Install

| Download | System |
|:--|:--|
| `nguidle.vpk` | PS Vita |
| `nguidle-prep-windows.exe` | Windows |
| `nguidle-prep-macos-app.zip` | macOS, Intel and Apple Silicon (double-click) |
| `nguidle-prep-macos` | macOS (terminal) |
| `nguidle-prep-linux-x86_64.AppImage` | Linux x86-64 (double-click) |
| `nguidle-prep-linux` | Linux x86-64 (terminal) |

### Windows

1. Install NGU Idle with Steam.
2. Run `nguidle-prep-windows.exe`. If Windows shows a blue warning, click **More info**, then **Run anyway**: the program is not signed.
3. Click **Find my game**, then **Use this game**. If nothing is found, click **Choose a folder** and select the `NGU IDLE` folder, the one with `NGUIdle.exe`.
4. Choose where to write the result. The program creates a folder named `nguidle`.
5. Continue with [Copy to the Vita](#copy-to-the-vita).

### macOS

The app is not signed by Apple, so the first launch needs one extra step.

1. Download `nguidle-prep-macos-app.zip`, open it, then double-click `nguidle-prep`.
2. macOS says it cannot verify the developer. Open **System Settings > Privacy & Security** and click **Open Anyway**. On older versions of macOS, right-click the app and choose **Open**.

From a terminal:

```sh
chmod +x nguidle-prep-macos
xattr -d com.apple.quarantine nguidle-prep-macos
./nguidle-prep-macos
```

### Linux

Download `nguidle-prep-linux-x86_64.AppImage`, allow it to run (right-click > Properties > Permissions > **Allow executing as program**), then double-click it.

From a terminal:

```sh
chmod +x nguidle-prep-linux
./nguidle-prep-linux
```

Then follow steps 3 to 5 of the Windows guide.

### Copy to the Vita

1. Copy the `nguidle` folder to `ux0:data/`, by USB or FTP. The result must look like this:

   ```text
   ux0:data/nguidle/
     ngu.pak
   ```

2. Install `nguidle.vpk` with VitaShell.
3. Start NGU Idle from the LiveArea. Loading takes about 8 seconds.

### Updating

Close the game and install the new VPK over the old one. Keep `ux0:data/nguidle/`: your saves are in it. You do not need to prepare the game again unless a release says so.

## Controls

<table>
<tr>
<td valign="top" width="50%">

### Move

| Input | Action |
|:--|:--|
| **D-pad / left stick** | Move the selection |
| **Right stick** | Scroll |
| **L / R** (tap) | Previous / next menu |
| **L** (hold) | List of all the menus |
| **Start** | Settings |
| **Select** | Info 'n Stuff |

</td>
<td valign="top" width="50%">

### Act

| Input | Action |
|:--|:--|
| **Cross** | Press, pick up or put down an item |
| **Circle** | Back |
| **Square** | Right click of the game |
| **Triangle** | Show or hide the information of the selection |
| **R** (hold) + button | Shortcuts of the page |
| **R + left / right** | Turn the pages of a list |

</td>
</tr>
</table>

<p align="center">
  <img src="docs/img/menu-list.png" alt="L held: the list of all the menus" width="80%"><br>
  <em>Hold L to see every menu, move to one, then release.</em>
</p>

### Shortcuts with R held

| Page | Shortcuts |
|:--|:--|
| **Adventure** | Cross, Circle, Square, Triangle, Up and Down are the six skills shown. **R + L** shows the next six. Left and Right change the zone |
| **Inventory** | Cross: trash, consume or transform. Circle: apply all boosts. Square: protect. Triangle: merge |
| **Cards** | Cross: throw away. Square: protect |
| **Other pages** | Triangle: take all energy back. Square: all magic. Circle: all of the third resource |

The touchscreen works too: tap and drag. Numbers are typed on a pad in the game, names with the Vita keyboard.

The size of the texts (100, 110 or 120 %) is in Settings, page 2.

## Saves

The game has an autosave and five numbered slots, in `ux0:data/nguidle/save/`. They are normal NGU Idle saves, so you can move them between Steam, PC, web and PS Vita.

### Bring a save

1. Close the game on both sides.
2. Copy your save to `ux0:data/nguidle/save/NGUSaveSteam.txt`. This replaces the current autosave, if there is one.
3. Start the game and choose **Load Autosave**.

To keep your current autosave, copy the file as `save/slots/slot-1.txt` instead (1 to 5, pick a free one) and open it with **Load Game**.

Your Steam save is `%USERPROFILE%\AppData\LocalLow\NGU Industries\NGU Idle\NGUSaveSteam.txt`.

### Take a save out

In **Load Game**, select a save and choose **Export Save**. The file goes to `ux0:data/nguidle/save/export/`. In the Steam version, click **Load Game** and choose that file.

Time away counts when you close the game or put the console to sleep.

## Status

Checked on two real consoles.

| Area | State |
|:--|:--|
| Game | Every menu works, on saves from a new game to Sadistic |
| Controls | Every control can be reached with the buttons |
| Speed | The game keeps real time, with 60 pictures a second most of the time |
| Long sessions | One hour of play on a late save: no slowdown, steady memory |

<table>
<tr>
<td width="50%"><img src="docs/img/adventure.png" alt="The Adventure page"></td>
<td width="50%"><img src="docs/img/yggdrasil.png" alt="The Yggdrasil page"></td>
</tr>
</table>

### Known limitations

- Opening a full page takes 0.3 to 0.5 seconds on a late save.
- With everything in the game running at once, the heaviest pages can fall to about 70 % of the real speed.
- A very full inventory can freeze the game for about a second when it boosts by itself, every 30 minutes.
- A sleep of more than half an hour has not been tested.
- Nobody has played a whole game on the console yet.

Two gains of time away are closer to what the running game gives than in the original: augments, and AutoAdvance in Basic Training. Steam is not connected: achievements are kept in the game and do not unlock on your Steam account.

Measures: [the Vita page of the engine](https://github.com/vallfrr/nguidle-rust/blob/main/docs/VITA.md).

## Problems

| Message or symptom | Fix |
|:--|:--|
| "The game data is missing or damaged" | `ngu.pak` must be at `ux0:data/nguidle/ngu.pak`, not in a second `nguidle` folder. |
| "The game data cannot be read" | Prepare the game again with the `nguidle-prep` of the same release and copy the folder again. |
| The game closes at once, or the screen stays empty | Check that `libshacccg.suprx` is in `ur0:data/` (install it with [ShaRKF00D](https://github.com/Rinnegatamante/ShaRKF00D)). |
| "The output folder already contains a folder named nguidle" | Choose another folder, or rename the old one. |
| `nguidle-prep` refuses the game | You need version 1.260. Use **Verify integrity** in Steam, then try again. |
| The game crashes | Open an [issue](https://github.com/vallfrr/nguidle-vita/issues) with `ux0:data/nguidle/log.txt`. |

## Build from source

You do not need this to play. See [docs/BUILDING.md](docs/BUILDING.md) for the build, the measures and the console tests, and [ARCHITECTURE.md](ARCHITECTURE.md) for the code.

## License

The code is under the **GNU General Public License v3.0**. See [LICENSE](LICENSE). It does not cover NGU Idle or its art.

## Legal

NGU Idle belongs to 4G (somethingggg). This project is not affiliated with or endorsed by 4G, Valve or Sony.

- The game is not included in this repository or in the downloads. Only a few of its interface images are, for the added screens: borders, buttons and a background. The port only works with your own copy of the game, and checks it before doing anything.
- Your original game folder is only read, never changed.
- The logo, the banner and the art in the screenshots belong to their authors.
- Please do not ask for game files in the issues.
- You need a Vita with custom firmware. Install and use this port at your own risk.

## Credits

**Project**
- **NGU Idle**: 4G (somethingggg), with most of the art by Musluk. If you like the game, support its author.
- **Port and engine**: [vallfrr](https://github.com/vallfrr), with AI tools for most of the code.

**Vita ecosystem**
- [VitaSDK](https://vitasdk.org) and vita-headers.
- [vitaGL](https://github.com/Rinnegatamante/vitaGL), vitaShaRK, SceShaccCgExt and math-neon, by Rinnegatamante and contributors.
- [ShaRKF00D](https://github.com/Rinnegatamante/ShaRKF00D), [VitaShell](https://github.com/TheOfficialFloW/VitaShell), [taiHEN](https://github.com/yifanlu/taiHEN) and [HENkaku](https://henkaku.xyz).
