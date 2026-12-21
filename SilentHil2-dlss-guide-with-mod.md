# Silent Hill 2 (2024 remake) - DLSS 5 guide

Adds DLSS 5, newer DLSS and frame generation files, removes film grain and gives a realistic horror look.

**Tested on:** Epic Games version 1.0.0.5, RTX 5070 Ti, driver 621.47, Windows 11, 2560x1440. The Steam version should be the same, but we did not test it.

**What you can expect** (Epic preset, ray tracing on, DLSS Quality, frame generation on)

| | FPS |
|---|---|
| DLSS 5 on | about 90 |
| DLSS 5 off | about 130 to 144 |

**Good to know**

- There is no HD texture pack in this setup. Better detail comes from DLSS 5 and the sharpness filter.
- Ray tracing is the game's own option. There is no path tracing.
- We built this setup step by step on one PC. We have not repeated it on a fresh copy of the game.

---

## 1. Download these files

1. **ReShade 6.8.0, the Addon version**
   - Where: [direct download from reshade.me](https://reshade.me/downloads/ReShade_Setup_6.8.0_Addon.exe)
   - What it does: loads the DLSS 5 add-on and the colour filter. The normal ReShade without "Addon" does not work.
2. **renodx-dlss5.addon64** and **nvngx_dlssnr.dll** (310.8.0)
   - Where: [RenoDX Discord](https://discord.com/invite/renodx) (free account)
   - How:
     1. Join the server.
     2. Type the file name into the search box of the server, for example `renodx-dlss5.addon64`.
     3. Take the version from the list at the end of this guide.
     4. [Check both files](README.md#is-my-download-the-right-file) before you use them.
   - What they do: the first one switches DLSS 5 on, the second one is NVIDIA's DLSS 5 itself.
3. **nvngx_dlss.dll** and **nvngx_dlssg.dll** (we used 310.8.0)
   - Where: [NVIDIA Streamline on GitHub](https://github.com/NVIDIA-RTX/Streamline/releases)
   - How:
     1. Open **Assets** of the newest version.
     2. Download the zip without "aarch64" or "arm64ec" in its name.
     3. Open the folder `bin\x64` in the zip and take the two files.
     4. Do not take them from `bin\x64\development`. Those are for developers.
   - What they do: newer DLSS (sharper picture) and newer frame generation. The versions on NVIDIA's page differ a little from the ones we tested.
4. **The files of this guide**
   - Where: [download this repo as a zip](https://github.com/HrithikRaj1999/install-game-mod-dlss5/archive/refs/heads/main.zip)
   - How:
     1. Click the link above and unpack the zip.
     2. Open the folder `files\silent-hill-2`.
   - What they do: `ReShade.ini` holds the DLSS 5 strength, `ReShadePreset.ini` the colours and `Vivid.fx` is the filter.

Do **not** use `dlss5-bridge.addon64` in this game. It crashed the game at the start.

---

## 2. Prepare

1. **Switch on one Windows option**
   1. Open **Settings > System > Display > Graphics**.
   2. Turn on **Hardware-accelerated GPU scheduling**.
      - What it does: frame generation needs it.
   3. Restart the PC if you changed it.
2. **Find the Win64 folder**
   1. Open the game folder.
      - Epic Games: open **Library**, click the three dots on the game, choose **Manage** and click the folder icon.
      - Steam: right-click the game and choose **Manage > Browse local files**.
   2. Open `SHProto`, then `Binaries`, then `Win64`.
   - You are in the right place when you see `SHProto-Win64-Shipping.exe`.
   - This guide calls it **the Win64 folder**.
3. **Start the game once, reach the main menu and close it**
   - What it does: the game writes its settings files.
4. **Make a backup folder and copy these into it**
   - `<game folder>\SHProto\Plugins\DLSS\Binaries\ThirdParty\Win64\nvngx_dlss.dll`
   - `<game folder>\SHProto\Plugins\Streamline\Binaries\ThirdParty\Win64\nvngx_dlssg.dll`
   - The folder `%LOCALAPPDATA%\SilentHill2\Saved`
     - Paste that path into the address bar of File Explorer.
     - What it is: your saves and settings.

---

## 3. Add the NVIDIA files

Close the game first.

1. **Newer DLSS**
   - Copy `nvngx_dlss.dll`
   - Into: `<game folder>\SHProto\Plugins\DLSS\Binaries\ThirdParty\Win64`
   - Choose **Replace**.
2. **Newer frame generation**
   - Copy `nvngx_dlssg.dll`
   - Into: `<game folder>\SHProto\Plugins\Streamline\Binaries\ThirdParty\Win64`
   - Choose **Replace**. The old version is 3.7.0.
3. **DLSS 5**
   - Copy `nvngx_dlssnr.dll`
   - Into: the Win64 folder
4. **Do not copy any file that starts with `sl.`**
   - Why: the game's own Streamline version must stay.

---

## 4. Install ReShade and the add-on

1. **Run the ReShade Addon setup**
   1. Click **Browse** and choose `SHProto-Win64-Shipping.exe` in the Win64 folder. Not `SHProto.exe`.
   2. Choose **DirectX 10/11/12**.
   3. Skip the effect packages.
   4. Finish.
      - You now have a new file `dxgi.dll` in the Win64 folder. Leave its name as it is.
2. **Copy `renodx-dlss5.addon64` into the Win64 folder**
   - What it does: switches DLSS 5 on.
3. **Copy everything from `files/silent-hill-2` into the Win64 folder. Choose Replace.**
   - [`ReShade.ini`](files/silent-hill-2/ReShade.ini)
   - [`ReShadePreset.ini`](files/silent-hill-2/ReShadePreset.ini)
   - the folder `reshade-shaders` with [`Vivid.fx`](files/silent-hill-2/reshade-shaders/Shaders/Vivid.fx) in it

### What is in `ReShade.ini`

- `KeyOverlay=36` - the **Home** key opens ReShade
- `ShowFPS=2` - shows the FPS in the corner (0 = hide)
- `PerformanceMode=0` - you can move the sliders while you play
- `AutoSavePreset=1` - slider changes are saved by themselves
- `[RenoDX.DLSS5]`
  - `NeuralUplift=1` - DLSS 5 is on (0 = off)
  - `NRIntensity=1` - DLSS 5 at full strength
  - `NRGlobalTone=1` - how much DLSS 5 may change the brightness of the whole picture. 1 = full.
  - `NRLocalTone=1` - the same for small areas. 1 = full.
  - `NRLocalStructure=1` - how much it redraws small details. 1 = full.
  - `NREnableUpscaling=1` - the add-on's normal value. In this game DLSS 5 still works at your full resolution, because the game's own DLSS enlarges the picture first.
  - The other lines are the add-on's normal values. The add-on writes them by itself.
  - Too dark or waxy for you? In the RenoDX-DLSSNR tab, lower Global Tone and Local Tone to 0.49 and Structure to 0.59.

### What is in `ReShadePreset.ini`

These are the sliders of the filter **Realistic horror look**:

- `Exposure=0.10` - a little brighter. Bright areas do not turn white.
- `Midtones=1.14` - opens up dark areas a bit. Lower is moodier.
- `Contrast=0.50` - clearer difference between light and dark
- `Vibrance=0.65` - makes dull colours stronger. Skin stays natural.
- `Saturation=0.10` - makes all colours a little stronger
- `Warmth=-0.008` - very slightly cooler picture
- `GrainCleanup=1.00` - removes speckle from fog, sky and walls
- `DetailSharpness=0.50` - sharpens leaves, bark and cloth, but not fog, sky or skin
- `KeyVivid@Vivid.fx=118` - the **F7** key switches the filter on and off

---

## 5. Remove film grain and coloured edges

Close the game first. It can overwrite the file.

1. **Open this file in Notepad**
   - Press **Windows + R**, paste the path and press Enter.
   - `%LOCALAPPDATA%\SilentHill2\Saved\Config\Windows\Engine.ini`
2. **Add these lines at the very end and save**

   ```ini
   [SystemSettings]
   r.FilmGrain=0
   r.SceneColorFringeQuality=0
   ```

   - `r.FilmGrain=0` - removes the film noise. The fog itself stays.
   - `r.SceneColorFringeQuality=0` - removes red and blue edges at the sides of the picture.

---

## 6. Set the game options

Start the game and open the display and graphics settings.

1. **Screen**
   - **Mode:** `Fullscreen`
   - **Resolution:** the real resolution of your monitor, for example `2560 x 1440`
   - **HDR:** `Off`
     - What it does: our colour filter is made for normal (SDR) pictures.
   - **V-Sync:** `Off`
   - **FPS limit:** `Unlimited`
2. **Graphics**
   - **Quality preset:** `Epic`
     - Want more FPS? Choose `High`.
   - **Ray tracing:** `On`
     - What it does: more real reflections and light.
   - **Upscaling:** `DLSS`, mode `Quality`
     - What it does: renders a smaller picture and enlarges it. Quality is the sharpest mode.
   - **Frame Generation:** `On`
     - What it does: adds one extra frame between two real ones, so the game looks smoother.
   - Change these in the game, not in the settings files. A wrong number there made the game use a lower DLSS mode.

---

## 7. Check that DLSS 5 is really on

1. **Press Home while you play**
2. **Open the tab RenoDX-DLSSNR**
   - It must say: `ACTIVE - NR INJECTED`
3. **Check the three sliders**
   - **Global Tone Intensity:** `1.00`
   - **Local Tone Intensity:** `1.00`
   - **Structure Intensity:** `1.00`
     - `1.00` is full strength, the add-on's normal value. The round arrow next to a slider also sets `1.00`.
4. **Open the Home tab of ReShade**
   - `Realistic horror look (F7)` must be ticked.
5. **Press Home again to close ReShade**

### Keys

- **F6** - DLSS 5 on or off
- **F7** - horror look on or off
- **Home** - open or close ReShade

---

## 8. Problems

1. **The game crashes at the start**
   1. Make sure `dlss5-bridge.addon64` is not in the Win64 folder.
   2. Make sure you did not copy any `sl.` files.
2. **The picture is too dark, grey or waxy for you**
   - Lower the sliders in part 7: Global Tone and Local Tone to `0.49`, Structure to `0.59`.
   - That is softer than our setup. Both work.
3. **The FPS number is only half as high**
   - Look at it while the game is in front. Frame generation pauses when you switch to another window.
4. **Low FPS**
   1. Choose the preset `High`.
   2. Still slow? Press **F6** to switch DLSS 5 off.
5. **The FPS number in the corner annoys you**
   - Change `ShowFPS=2` to `ShowFPS=0` in `ReShade.ini`.

---

## 9. Remove everything

1. Delete these from the Win64 folder:
   - `dxgi.dll`, `ReShade.ini`, `ReShadePreset.ini`, `ReShade.log`, the folder `reshade-shaders`
   - `renodx-dlss5.addon64`, `nvngx_dlssnr.dll`
2. Put `nvngx_dlss.dll` and `nvngx_dlssg.dll` from your backup back into their folders.
3. Delete the 3 lines from `Engine.ini`.

---

## 10. All settings in one place

Every file and value of this setup on one page. Use it to check your game.

1. **In the Win64 folder** (`<game folder>\SHProto\Binaries\Win64`)
   - `dxgi.dll` - ReShade, made by the setup ([step 4](#4-install-reshade-and-the-add-on))
   - `renodx-dlss5.addon64` and `nvngx_dlssnr.dll` - DLSS 5 ([step 3](#3-add-the-nvidia-files) and [step 4](#4-install-reshade-and-the-add-on))
   - [`ReShade.ini`](files/silent-hill-2/ReShade.ini) - DLSS 5 strength, copy it as it is ([values](#what-is-in-reshadeini))
   - [`ReShadePreset.ini`](files/silent-hill-2/ReShadePreset.ini) - colours, copy it as it is ([values](#what-is-in-reshadepresetini))
   - `reshade-shaders\Shaders\`[`Vivid.fx`](files/silent-hill-2/reshade-shaders/Shaders/Vivid.fx) - the colour filter
2. **In the plugin folders** ([step 3](#3-add-the-nvidia-files))
   - `<game folder>\SHProto\Plugins\DLSS\Binaries\ThirdParty\Win64\nvngx_dlss.dll` - 310.8.0
   - `<game folder>\SHProto\Plugins\Streamline\Binaries\ThirdParty\Win64\nvngx_dlssg.dll` - 310.8.0
3. **`%LOCALAPPDATA%\SilentHill2\Saved\Config\Windows\Engine.ini`** ([step 5](#5-remove-film-grain-and-coloured-edges))
   - These lines at the very end:

   ```ini
   [SystemSettings]
   r.FilmGrain=0
   r.SceneColorFringeQuality=0
   ```

4. **The game options** ([step 6](#6-set-the-game-options))
   - Set them in the game menu. Do not type them into the file.
   - The game saves them in `GameUserSettings.ini`, in the same folder as `Engine.ini`. To check, these lines should be:
     - `FullscreenMode=0` - Fullscreen
     - `ResolutionSizeX=2560` and `ResolutionSizeY=1440` - your monitor
     - `bUseVSync=False` - V-Sync off
     - `FrameRateLimit=0.000000` - no FPS limit
     - `bUseHDRDisplayOutput=False` - HDR off
     - `bUseDynamicResolution=False`
     - The quality lines. `3` is Epic:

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

| File | Version | SHA-256 |
|---|---|---|
| `renodx-dlss5.addon64` | 4.7 | `d5adf82eb44b065f4c590ac91fe824bab07afea0eb9f994bde936710c8593952` |
| `nvngx_dlssnr.dll` | 310.8.0 | `e16bcf15e16e13f527491cdf7845b2fe6521a738d8f7c9c721866a8496e1fc8e` |
| `nvngx_dlss.dll` | 310.8.0 | `c85f971ce023c9f3492fc7455f0b01a24ba18ea39636407a846902c4360b0b7e` |
| `nvngx_dlssg.dll` | 310.8.0 | `5d5cbf14d2727d47f93fd10bf77bd91708ae122482a6f86fd564971641ebd47b` |
| `dxgi.dll` (ReShade) | 6.8.0 Addon | `0cee63f9c9f13f3ac909c5b4903f4dbb4b719a7ab3b4f13b0deaf83c814b94f7` |

The [README](README.md#is-my-download-the-right-file) shows how to check a file.
