# Silent Hill 2 (2024 remake) - DLSS 5 guide

This guide helps you add DLSS 5 to Silent Hill 2, one step at a time.

## What you get

- DLSS 5 in the game.
- Newer DLSS and frame generation files.
- No film grain.
- A realistic horror look.

**Tested on:**

- Game: Epic Games version 1.0.0.5
- Graphics card: RTX 5070 Ti, driver 621.47
- Windows 11
- Screen: 2560x1440
- The Steam version should be the same. But we did not test it.

**Your FPS** (Epic preset, ray tracing on, DLSS Quality, frame generation on):

| | FPS |
|---|---|
| DLSS 5 on | about 90 |
| DLSS 5 off | about 130 to 144 |

**Good to know:**

- There is no HD texture pack in this setup.
- Better detail comes from DLSS 5 and the sharpness filter.
- Ray tracing is the game's own option. There is no path tracing.
- We built this setup step by step on one PC.
- We have not repeated it on a fresh copy of the game.

## Before you start

- [ ] Silent Hill 2 (2024 remake) is on your PC.
- [ ] You have a free Discord account. Two files come from there.
- [ ] You have File Explorer and Notepad. Both come with Windows.
- [ ] You will do one step at a time, in order.

## Words you will see

- **Game folder:** the folder where the game is installed. Paths here write it as `<game folder>`.
- **Win64 folder:** a folder inside the game folder. Most files go here. [Step 2](#step-2-get-your-pc-and-the-game-ready) shows you where.
- **Notepad:** a simple text app in Windows. To open a file with it, right-click the file. Click **Open with**, then **Notepad**.
- **ReShade:** a free tool that adds filters to games. It also loads add-ons.
- **Add-on:** a small extra file for ReShade. Ours switches DLSS 5 on.
- **DLSS 5:** a new NVIDIA feature. It changes the light and redraws small details.
- **Frame generation:** adds one extra frame between two real ones. The game looks smoother.
- **FPS:** frames per second. A higher number means smoother play.

---

## Step 1: Download the files

You need four downloads. Save them all in one folder you can find again.

### Download 1: ReShade 6.8.0 (Addon version)

1. Click this link: [ReShade 6.8.0 Addon from reshade.me](https://reshade.me/downloads/ReShade_Setup_6.8.0_Addon.exe).
   - 💡 Why: ReShade loads the DLSS 5 add-on and the colour filter.
   - ⚠️ Careful: You need the "Addon" version. The normal ReShade does not work.

### Download 2: two DLSS 5 files from Discord

You need **renodx-dlss5.addon64** and **nvngx_dlssnr.dll** (310.8.0).

- The first one switches DLSS 5 on.
- The second one is NVIDIA's DLSS 5 itself.

1. Open the [RenoDX Discord](https://discord.com/invite/renodx). You need a free account.
2. Join the server.
3. Click the search box of the server.
4. Type the file name, for example `renodx-dlss5.addon64`.
5. Pick the version from the list at the end of this guide: [Files we tested](#files-we-tested).
6. Download the file.
7. Do the same for `nvngx_dlssnr.dll`.
8. [Check both files](README.md#is-my-download-the-right-file) before you use them.

### Download 3: two newer NVIDIA files from GitHub

You need **nvngx_dlss.dll** and **nvngx_dlssg.dll**. We used 310.8.0.

- The first one is newer DLSS. It gives a sharper picture.
- The second one is newer frame generation.

1. Open [NVIDIA Streamline on GitHub](https://github.com/NVIDIA-RTX/Streamline/releases).
2. Find the newest version.
3. Click **Assets** under it.
4. Download the zip without "aarch64" or "arm64ec" in its name.
5. Unpack the zip: right-click it, then click **Extract All** and **Extract**.
   - 💡 Why: This turns the zip into a normal folder.
6. Open the new folder.
7. Find the folder `bin\x64` inside it.
   - ✅ Check: `nvngx_dlss.dll` and `nvngx_dlssg.dll` are in there. You copy them in Step 3.
   - ⚠️ Careful: Do not take them from `bin\x64\development`. Those are for developers.

NVIDIA's versions there are a little different from the ones we tested.

### Download 4: the files of this guide

1. Click [download this repo as a zip](https://github.com/HrithikRaj1999/install-game-mod-dlss5/archive/refs/heads/main.zip).
2. Unpack the zip: right-click it, then click **Extract All** and **Extract**.
3. Open the new folder.
4. Open the folder `files\silent-hill-2` inside it.
   - 💡 Why: These are the files you add in Step 4.

What is inside:

- `ReShade.ini` holds the DLSS 5 strength.
- `ReShadePreset.ini` holds the colours.
- `Vivid.fx` is the colour filter.

⚠️ **Careful:** Do **not** use `dlss5-bridge.addon64` in this game. It crashed the game at the start.

---

## Step 2: Get your PC and the game ready

### Turn on one Windows option

1. Open the Windows **Settings** app.
2. Click **System**, then **Display**, then **Graphics**.
3. Turn on **Hardware-accelerated GPU scheduling**.
   - 💡 Why: Frame generation needs it.
4. Restart the PC if you changed it.

### Find the Win64 folder

1. Open the game folder.
   - Epic Games: In **Library**, click the three dots on the game. Click **Manage**, then the folder icon.
   - Steam: Right-click the game. Click **Manage > Browse local files**.
2. Open `SHProto`, then `Binaries`, then `Win64`.
   - ✅ Check: You see the file `SHProto-Win64-Shipping.exe`.
3. Remember this folder. This guide calls it **the Win64 folder**.

### Start the game once

1. Start the game.
2. Wait for the main menu.
3. Close the game.
   - 💡 Why: The game writes its settings files.

### Make a backup

A backup is a safe copy. With it you can undo everything later.

How to copy a file: click it and press **Ctrl + C**. Open the other folder and press **Ctrl + V**.

1. Right-click an empty spot on your Desktop.
2. Click **New**, then **Folder**.
3. Type Backup as the name and press **Enter**.
4. Copy this file into Backup: `<game folder>\SHProto\Plugins\DLSS\Binaries\ThirdParty\Win64\nvngx_dlss.dll`
5. Copy this file into Backup: `<game folder>\SHProto\Plugins\Streamline\Binaries\ThirdParty\Win64\nvngx_dlssg.dll`
6. Click the address bar at the top of File Explorer.
7. Paste this path: `%LOCALAPPDATA%\SilentHill2\Saved`
8. Press **Enter**.
   - 💡 Why: This folder holds your saves and settings.
9. Press **Alt + Up arrow** to go one folder up.
10. Copy the **Saved** folder into Backup.

---

## Step 3: Add the NVIDIA files

⚠️ **Careful:** Close the game first.

### Newer DLSS

1. Copy `nvngx_dlss.dll` from the `bin\x64` folder of Download 3.
2. Open this folder: `<game folder>\SHProto\Plugins\DLSS\Binaries\ThirdParty\Win64`
3. Paste the file.
4. Click **Replace**.
   - 💡 Why: Newer DLSS gives a sharper picture.

### Newer frame generation

1. Copy `nvngx_dlssg.dll` from the `bin\x64` folder of Download 3.
2. Open this folder: `<game folder>\SHProto\Plugins\Streamline\Binaries\ThirdParty\Win64`
3. Paste the file.
4. Click **Replace**.
   - 💡 Why: This is newer frame generation. The old version is 3.7.0.

### DLSS 5

1. Copy `nvngx_dlssnr.dll` from Download 2.
2. Paste it into the Win64 folder.
   - 💡 Why: This is DLSS 5 itself.

⚠️ **Careful:** Do not copy any file that starts with `sl.`. The game's own Streamline version must stay.

---

## Step 4: Install ReShade and the add-on

### Install ReShade

1. Double-click the ReShade file from Download 1.
2. Click **Browse**.
3. Find the Win64 folder and choose `SHProto-Win64-Shipping.exe`.
   - ⚠️ Careful: Not `SHProto.exe`.
4. Choose **DirectX 10/11/12**.
5. Skip the effect packages.
6. Click **Finish**.
   - ✅ Check: The Win64 folder has a new file `dxgi.dll`.
   - ⚠️ Careful: Leave its name as it is.

### Add the DLSS 5 add-on

1. Copy `renodx-dlss5.addon64` into the Win64 folder.
   - 💡 Why: It switches DLSS 5 on.

### Add the files of this guide

The folder `files/silent-hill-2` from Download 4 has these things:

- [`ReShade.ini`](files/silent-hill-2/ReShade.ini)
- [`ReShadePreset.ini`](files/silent-hill-2/ReShadePreset.ini)
- the folder `reshade-shaders`, with [`Vivid.fx`](files/silent-hill-2/reshade-shaders/Shaders/Vivid.fx) in it

1. Open the folder `files/silent-hill-2`.
2. Press **Ctrl + A** to select everything.
3. Press **Ctrl + C** to copy.
4. Open the Win64 folder.
5. Press **Ctrl + V** to paste.
6. Click **Replace** if Windows asks.
   - ✅ Check: `ReShade.ini`, `ReShadePreset.ini` and `reshade-shaders` are in the Win64 folder.

### What is in `ReShade.ini`

You do not need to change anything here. This part only explains the file.

- `KeyOverlay=36`: the **Home** key opens ReShade.
- `ShowFPS=2`: shows the FPS in the corner. 0 hides it.
- `PerformanceMode=0`: you can move the sliders while you play.
- `AutoSavePreset=1`: slider changes are saved by themselves.

The part `[RenoDX.DLSS5]` is for DLSS 5:

- `NeuralUplift=1`: DLSS 5 is on. 0 is off.
- `NRIntensity=1`: DLSS 5 at full strength.
- `NRGlobalTone=1`: how much DLSS 5 may change the brightness of the whole picture. 1 is full.
- `NRLocalTone=1`: the same for small areas. 1 is full.
- `NRLocalStructure=1`: how much it redraws small details. 1 is full.
- `NREnableUpscaling=1`: the add-on's normal value.
  - 💡 Why: The game's own DLSS makes the picture bigger first. So DLSS 5 still works at full resolution.
- The other lines are the add-on's normal values. The add-on writes them by itself.

Too dark or waxy for you? Open the RenoDX-DLSSNR tab in ReShade. Then:

- Lower Global Tone and Local Tone to 0.49.
- Lower Structure to 0.59.

### What is in `ReShadePreset.ini`

These are the sliders of the filter **Realistic horror look**:

- `Exposure=0.10`: a little brighter. Bright areas do not turn white.
- `Midtones=1.14`: makes dark areas a bit lighter. Lower is moodier.
- `Contrast=0.50`: clearer difference between light and dark.
- `Vibrance=0.65`: makes dull colours stronger. Skin stays natural.
- `Saturation=0.10`: makes all colours a little stronger.
- `Warmth=-0.008`: a very slightly cooler picture.
- `GrainCleanup=1.00`: removes tiny specks from fog, sky and walls.
- `DetailSharpness=0.50`: sharpens leaves, bark and cloth. Not fog, sky or skin.
- `KeyVivid@Vivid.fx=118`: the **F7** key switches the filter on and off.

---

## Step 5: Remove film grain and coloured edges

- **Film grain:** tiny moving dots, like on old film.
- **Coloured edges:** red and blue lines at the sides of the picture.

1. Close the game.
   - 💡 Why: The game can overwrite the file.
2. Press **Windows + R** on your keyboard.
   - ✅ Check: A small **Run** box opens.
3. Paste this path into the box: `%LOCALAPPDATA%\SilentHill2\Saved\Config\Windows\Engine.ini`
4. Press **Enter**.
   - ✅ Check: The file opens in Notepad. If Windows asks for an app, pick **Notepad**.
5. Press **Ctrl + End** to jump to the very end of the file.
6. Press **Enter** to start a new line.
7. Copy these 3 lines:

   ```ini
   [SystemSettings]
   r.FilmGrain=0
   r.SceneColorFringeQuality=0
   ```

8. Press **Ctrl + V** to paste them into Notepad.
9. Press **Ctrl + S** to save.
10. Close Notepad.

What the lines do:

- `r.FilmGrain=0`: removes the film noise. The fog itself stays.
- `r.SceneColorFringeQuality=0`: removes the red and blue edges at the sides of the picture.

---

## Step 6: Set the game options

1. Start the game.
2. Open the display and graphics settings.
3. Set the options below.

### Screen

- **Mode:** `Fullscreen`
- **Resolution:** the real resolution of your monitor, for example `2560 x 1440`
- **HDR:** `Off`
  - 💡 Why: Our colour filter is made for normal (SDR) pictures.
- **V-Sync:** `Off`
- **FPS limit:** `Unlimited`

### Graphics

- **Quality preset:** `Epic`. Want more FPS? Choose `High`.
- **Ray tracing:** `On`
  - 💡 Why: More real reflections and light.
- **Upscaling:** `DLSS`, mode `Quality`
  - 💡 Why: The game draws a smaller picture and makes it bigger. Quality is the sharpest mode.
- **Frame Generation:** `On`
  - 💡 Why: It adds one extra frame between two real ones. The game looks smoother.

⚠️ **Careful:** Change these in the game, not in the settings files.
A wrong number there made the game use a lower DLSS mode.

---

## Check that DLSS 5 works

1. Press **Home** while you play.
   - ✅ Check: ReShade opens.
2. Open the tab **RenoDX-DLSSNR**.
   - ✅ Check: It says `ACTIVE - NR INJECTED`.
3. Make sure **Global Tone Intensity** says `1.00`.
4. Make sure **Local Tone Intensity** says `1.00`.
5. Make sure **Structure Intensity** says `1.00`.
   - 💡 Why: `1.00` is full strength, the add-on's normal value. The round arrow next to a slider also sets `1.00`.
6. Open the **Home** tab of ReShade.
7. Make sure `Realistic horror look (F7)` is ticked.
8. Press **Home** again to close ReShade.

Is the picture too dark for you? See [If something goes wrong](#if-something-goes-wrong).

## Keys

- **F6:** DLSS 5 on or off
- **F7:** horror look on or off
- **Home:** open or close ReShade

---

## If something goes wrong

### The game crashes at the start

1. Make sure `dlss5-bridge.addon64` is not in the Win64 folder.
2. Make sure you did not copy any `sl.` files.

### The picture is too dark, grey or waxy for you

1. Press **Home** while you play.
2. Open the tab **RenoDX-DLSSNR**.
3. Change **Global Tone Intensity** from `1.00` to `0.49`.
4. Change **Local Tone Intensity** from `1.00` to `0.49`.
5. Change **Structure Intensity** from `1.00` to `0.59`.
   - 💡 Why: That is softer than our setup. Both work.

### The FPS number is only half as high

1. Click the game so it is in front.
2. Look at the FPS number again.
   - 💡 Why: Frame generation pauses when you switch to another window.

### Low FPS

1. Choose the preset `High` in the game.
2. Still slow? Press **F6** to switch DLSS 5 off.

### The FPS number in the corner annoys you

1. Close the game.
2. Open the Win64 folder.
3. Open `ReShade.ini` with Notepad: right-click it, then click **Open with** > **Notepad**.
4. Change `ShowFPS=2` to `ShowFPS=0`.
   - 💡 Why: 0 hides the FPS number.
5. Press **Ctrl + S** to save.

---

## Remove everything

These are the things to delete from the Win64 folder:

- `dxgi.dll`, `ReShade.ini`, `ReShadePreset.ini`, `ReShade.log`, the folder `reshade-shaders`
- `renodx-dlss5.addon64`, `nvngx_dlssnr.dll`

To delete something, click it and press **Delete**.

1. Open the Win64 folder.
2. Delete the files and the folder in the list above.
3. Copy `nvngx_dlss.dll` from your Backup folder back into its folder from Step 3.
4. Copy `nvngx_dlssg.dll` from your Backup folder back into its folder from Step 3.
5. Click **Replace** each time Windows asks.
6. Open `Engine.ini` the same way as in [Step 5](#step-5-remove-film-grain-and-coloured-edges).
7. Delete the 3 lines you added.
8. Press **Ctrl + S** to save.

---

## All settings in one place

This part is for experts. It shows every file and value on one page. Use it to check your game.

### In the Win64 folder

The Win64 folder is `<game folder>\SHProto\Binaries\Win64`.

- `dxgi.dll`: ReShade. The setup makes it ([Step 4](#step-4-install-reshade-and-the-add-on)).
- `renodx-dlss5.addon64` and `nvngx_dlssnr.dll`: DLSS 5 ([Step 3](#step-3-add-the-nvidia-files) and [Step 4](#step-4-install-reshade-and-the-add-on)).
- [`ReShade.ini`](files/silent-hill-2/ReShade.ini): DLSS 5 strength. Copy it as it is ([values](#what-is-in-reshadeini)).
- [`ReShadePreset.ini`](files/silent-hill-2/ReShadePreset.ini): colours. Copy it as it is ([values](#what-is-in-reshadepresetini)).
- `reshade-shaders\Shaders\`[`Vivid.fx`](files/silent-hill-2/reshade-shaders/Shaders/Vivid.fx): the colour filter.

### In the plugin folders

These come from [Step 3](#step-3-add-the-nvidia-files).

- `<game folder>\SHProto\Plugins\DLSS\Binaries\ThirdParty\Win64\nvngx_dlss.dll`: 310.8.0
- `<game folder>\SHProto\Plugins\Streamline\Binaries\ThirdParty\Win64\nvngx_dlssg.dll`: 310.8.0

### In the Engine.ini file

The file is `%LOCALAPPDATA%\SilentHill2\Saved\Config\Windows\Engine.ini` ([Step 5](#step-5-remove-film-grain-and-coloured-edges)).

These lines are at the very end:

```ini
[SystemSettings]
r.FilmGrain=0
r.SceneColorFringeQuality=0
```

### The game options

Set them in the game menu ([Step 6](#step-6-set-the-game-options)). Do not type them into the file.

The game saves them in `GameUserSettings.ini`. It is in the same folder as `Engine.ini`.

To check, these lines should be:

- `FullscreenMode=0`: Fullscreen
- `ResolutionSizeX=2560` and `ResolutionSizeY=1440`: your monitor
- `bUseVSync=False`: V-Sync off
- `FrameRateLimit=0.000000`: no FPS limit
- `bUseHDRDisplayOutput=False`: HDR off
- `bUseDynamicResolution=False`

The quality lines. `3` is Epic:

```ini
sg.ResolutionQuality=100
sg.ViewDistanceQuality=3
sg.AntiAliasingQuality=3
sg.ShadowQuality=3
sg.GlobalIlluminationQuality=3
sg.ReflectionQuality=3
sg.PostProcessQuality=3
sg.TextureQuality=3
sg.EffectsQuality=3
sg.FoliageQuality=3
sg.ShadingQuality=3
```

---

## Files we tested

SHA-256 is like a fingerprint of a file. If it matches, you have the right file.

| File | Version | SHA-256 |
|---|---|---|
| `renodx-dlss5.addon64` | 4.7 | `d5adf82eb44b065f4c590ac91fe824bab07afea0eb9f994bde936710c8593952` |
| `nvngx_dlssnr.dll` | 310.8.0 | `e16bcf15e16e13f527491cdf7845b2fe6521a738d8f7c9c721866a8496e1fc8e` |
| `nvngx_dlss.dll` | 310.8.0 | `c85f971ce023c9f3492fc7455f0b01a24ba18ea39636407a846902c4360b0b7e` |
| `nvngx_dlssg.dll` | 310.8.0 | `5d5cbf14d2727d47f93fd10bf77bd91708ae122482a6f86fd564971641ebd47b` |
| `dxgi.dll` (ReShade) | 6.8.0 Addon | `0cee63f9c9f13f3ac909c5b4903f4dbb4b719a7ab3b4f13b0deaf83c814b94f7` |

The [README](README.md#is-my-download-the-right-file) shows how to check a file.
