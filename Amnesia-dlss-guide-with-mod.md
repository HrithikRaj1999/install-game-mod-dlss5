# Amnesia: The Bunker - DLSS 5 guide

Adds DLSS 5, DLAA (cleaner edges) and better contact shadows. No game file is changed.

**Tested on:** Steam version, RTX 5070 Ti, driver 621.47, Windows 11.

**What you can expect**

| | FPS | Graphics card power |
|---|---|---|
| DLSS 5 off, 3200x1800 | 120 (the limit we set) | about 205 to 220 W |
| DLSS 5 on, 3200x1800 | 51 to 55 | about 300 W |
| DLSS 5 on, 2560x1440 | should be higher, not measured yet | - |

**Good to know**

- This game has no ray tracing or path tracing, and there is no mod for it.
- In our dark test room, DLSS 5 on and off looked very similar. Compare hands, guns and walls.
- We built this setup step by step on one PC. We have not repeated it on a fresh copy of the game.

---

## 1. Download these files

1. **DLAA and CORTAO 1.3.1**
   - Where: [Nexus Mods, mod 55](https://www.nexusmods.com/amnesiathebunker/mods/55?tab=files) (free login)
   - How:
     1. Log in.
     2. Click the orange button **Manual** at the top, then **Slow download**. It is free.
   - What it does: gives the game NVIDIA DLAA. DLSS 5 needs this, because the game has no DLSS of its own.
2. **ReShade 6.8.0, the Addon version**
   - Where: [direct download from reshade.me](https://reshade.me/downloads/ReShade_Setup_6.8.0_Addon.exe)
   - What it does: loads the two add-ons below. The normal ReShade without "Addon" does not work.
3. **dlss5-bridge.addon64, version 1.4.13-pre8**
   - Where: [direct download](https://github.com/NIGos/dlss5-bridge/releases/download/v1.4.13-pre8/dlss5-bridge.addon64) or the [page of the author, NIGos](https://github.com/NIGos/dlss5-bridge/releases/tag/v1.4.13-pre8)
   - What it does: carries the picture from the DLAA mod (DirectX 11) to DLSS 5 (DirectX 12).
4. **renodx-dlss5.addon64** and **nvngx_dlssnr.dll** (310.8.0)
   - Where: [RenoDX Discord](https://discord.com/invite/renodx) (free account)
   - How:
     1. Join the server.
     2. Type the file name into the search box of the server, for example `renodx-dlss5.addon64`.
     3. Take the version from the list at the end of this guide.
     4. [Check both files](README.md#is-my-download-the-right-file) before you use them.
   - What they do: the first one switches DLSS 5 on, the second one is NVIDIA's DLSS 5 itself.
5. **The files of this guide**
   - Where: [download this repo as a zip](https://github.com/HrithikRaj1999/install-game-mod-dlss5/archive/refs/heads/main.zip)
   - How:
     1. Click the link above and unpack the zip.
     2. Open the folder `files\amnesia-the-bunker`.
   - What they do: `Patch-DLAA` joins the DLAA mod and ReShade, `ReShade.ini` holds the DLSS 5 strength.

---

## 2. Prepare the game

1. **Find the game folder**
   1. In Steam, right-click the game.
   2. Choose **Manage > Browse local files**.
      - You are in the right place when you see `AmnesiaTheBunker.exe`.
      - This guide calls it **the game folder**.
2. **Make a backup**
   1. Copy the whole game folder to another drive (about 18 GB).
      - What it does: you can always go back.
   2. Copy this folder too: `Documents\My Games\Amnesia The Bunker`
      - What it does: keeps your saves and settings safe.
3. **Start the game once, reach the main menu and close it**
   - What it does: the game writes its settings file, which you need later.

---

## 3. Install the DLAA mod

1. **Unpack the DLAA zip into the game folder**
   - You now have these next to `AmnesiaTheBunker.exe`:
     - `dbghelp.dll` - the mod
     - `BunkerDLAA.ini` - its settings
     - `BunkerDLAA` - a folder with NVIDIA's DLSS file
2. **Copy one file**
   1. Open the `BunkerDLAA` folder.
   2. Copy `nvngx_dlss.dll`.
   3. Paste it into the game folder, next to `AmnesiaTheBunker.exe`.
      - What it does: the bridge looks for the file there. Without it, DLSS 5 cannot start.
3. **Leave `BunkerDLAA.ini` as it is.** The values we use are the mod's own:
   - `[AntiAliasing] Mode=0` - DLAA is on (1 = off)
   - `[AmbientOcclusion] Mode=0` - better contact shadows are on (1 = the game's own)
   - `Samples=32` and `Rays=32` - best shadow quality (lower is faster)
   - `Intensity=1.50` - how dark the contact shadows are (lower is brighter)

---

## 4. Install ReShade

1. **Run the ReShade Addon setup**
   1. Click **Browse** and choose `AmnesiaTheBunker.exe` in the game folder.
   2. Choose **OpenGL**.
   3. Skip the effect packages.
   4. Finish.
      - You now have a new file `opengl32.dll` in the game folder.
2. **Rename `opengl32.dll` to `ReShade64.dll`**
   - What it does: this is the most important step.
     - Named `opengl32.dll`, ReShade sees only OpenGL. DLSS 5 stops after about 4 frames.
     - Named `dxgi.dll`, ReShade sees only DirectX. DLSS 5 stops after 1 frame.
     - Named `ReShade64.dll`, it sees both, and DLSS 5 keeps running.
3. **Copy [`ReShade.ini`](files/amnesia-the-bunker/ReShade.ini) from this repo into the game folder. Replace the old one.** It contains:
   - `KeyOverlay=35` - the **End** key opens ReShade. The DLAA mod already uses Home.
   - `NeuralUplift=1` - DLSS 5 is on (0 = off)
   - `NRIntensity=1` - total strength, 1 = full
   - `NRGlobalTone=0.5` - how much DLSS 5 may change the brightness of the whole picture. 1 can look dim.
   - `NRLocalTone=0.5` - the same for small areas of light and shadow
   - `NRLocalStructure=0.6` - how much it redraws small details. 1 can look waxy.
   - `NRUICorrection=0` - no extra work for the menus, because the mod runs before they are drawn

---

## 5. Join the DLAA mod and ReShade

ReShade has a name now that the game does not load by itself. This tool tells the DLAA mod to load it.

1. **Copy these two files from this repo into the game folder**
   - [`Patch-DLAA.bat`](files/amnesia-the-bunker/Patch-DLAA.bat)
   - [`Patch-DLAA.ps1`](files/amnesia-the-bunker/Patch-DLAA.ps1)
2. **Double-click `Patch-DLAA.bat`**
   - It must say: `DONE. The DLAA mod now loads ReShade64.dll too.`
   - What it changes: one entry in the mod's `dbghelp.dll`. Nothing else.
   - It keeps the original as `dbghelp_original.dll`.
   - If Windows warns you, open `Patch-DLAA.ps1` in Notepad first. You can read everything it does.

---

## 6. Add DLSS 5

1. **Copy these three files into the game folder**
   - `dlss5-bridge.addon64`
   - `renodx-dlss5.addon64`
   - `nvngx_dlssnr.dll`
2. **Start the game once, reach the main menu and close it**
   - What it does: the bridge writes its settings file `dlss5-bridge.cfg`.
3. **Open `dlss5-bridge.cfg` in Notepad and change one line**
   - Old: `vk_mirror=1`
   - New: `vk_mirror=0`
   - What it does: switches off the Vulkan part, which this game does not use. With 1, DLSS 5 was sometimes thrown out while the game was starting.
4. **Check another line in the same file**
   - It must be: `stage=3`
   - What it does: 3 = DLSS 5 on, 0 = DLSS 5 off.
5. **Save and close Notepad**

---

## 7. Set the game options

Start the game and open **Options**.

1. **Display**
   - **Resolution:** the real resolution of your monitor, for example `2560 x 1440`
   - **Resolution Scale:** `100`
     - What it does: 100 is your real resolution. Higher values look a little cleaner but cost many FPS. 130 on a 1440p monitor already means 3200x1800.
   - **Dynamic Resolution:** `Off`
     - What it does: the picture stays equally sharp all the time.
   - **Display Mode:** `Borderless`
     - What it does: switching to other windows is safer. We saw a black screen in Fullscreen.
   - **V-Sync:** `Off`
     - What it does: less mouse delay. Choose On if you see torn lines in the picture.
   - **Framerate:** `120 FPS`
     - What it does: lifts the usual 60 FPS limit. Do not go much higher, players report physics problems.
2. **Graphics**
   - **SSAO:** `On`
     - What it does: the better contact shadows of the mod replace SSAO, so it must be on.
   - **Texture Filter:** the highest **AF** value (x16)
     - What it does: floors and walls stay sharp at an angle.
   - **Film Grain:** `Off`
     - What it does: removes the noise from the picture.
3. **Gamma**
   - We use exactly `1.2`. The normal value is `1.0`.
     - What it does: makes dark places brighter. The first level, a trench at night, is almost black even without mods.
   - The easy way: open **Setup Gamma** and move the slider a little to the right.
   - The exact way:
     1. Close the game. It overwrites this file when it closes.
     2. Open `Documents\My Games\Amnesia The Bunker\Main\<your name>_user_settings.cfg` in Notepad.
     3. Find `Gamma="1.000000"`.
     4. Change it to `Gamma="1.200000"` and save.

---

## 8. Check that DLSS 5 is really on

1. **Play for a minute, then close the game**
2. **Open `ReShade.log` in the game folder**
   - Good: a line with `inline feature 18 evaluation succeeded (count=60`
     - What it means: DLSS 5 ran for 60 frames and keeps going.
   - Not enough: only a line with `count=1`
     - What it means: DLSS 5 started once and stopped. Repeat parts 4 and 5.
   - Bad: a line with `workset pool exhausted`
     - What it means: ReShade has the wrong name. Repeat part 4, step 2.
3. **Or look at your graphics card while you play**
   - With DLSS 5 on, the power use jumps. On our RTX 5070 Ti it went from about 205 to 300 W.

---

## 9. Switch DLSS 5 on and off

1. Open `dlss5-bridge.cfg` in Notepad. The game can stay open.
2. Change one line and save:
   - `stage=0` - off
   - `stage=3` - on
3. Wait about 2 seconds. No restart is needed.

---

## 10. Problems

1. **The game does not start**
   - Delete `dbghelp.dll` and `ReShade64.dll` from the game folder. All mods are off then.
   - Start again at part 3.
2. **The picture is very dark**
   1. Raise **Gamma** a little.
   2. Press **Home** and lower **Intensity** under Ambient occlusion from `1.50` to `1.00`.
3. **Low FPS**
   1. Set **Resolution Scale** to `100`.
   2. Still slow? Set `stage=0`. DLAA stays on and the game is much faster.
4. **The whole screen is black**
   1. Wait. The game fades from black when it loads a level.
   2. Set **Display Mode** to `Borderless`.
5. **The game freezes when you quit**
   - With the mods, the game can stop responding after you click Quit. Windows closes it after a few seconds.
   - It happens at the very end only, after the game has saved. In our test it never froze while playing (1 h 40 min).

---

## 11. Remove everything

1. Delete these from the game folder:
   - `dbghelp.dll`, `dbghelp_original.dll`, `BunkerDLAA.ini`, `BunkerDLAA.log`, the `BunkerDLAA` folder
   - `ReShade64.dll`, `ReShade.ini`, `ReShade.log`, `ReShadePreset.ini`
   - `dlss5-bridge.addon64`, `dlss5-bridge.cfg`, `dlss5-bridge.log`
   - `renodx-dlss5.addon64`, `nvngx_dlssnr.dll`, `nvngx_dlss.dll`
   - `Patch-DLAA.bat`, `Patch-DLAA.ps1`
2. Set **Gamma** back to the middle in the game.

---

## 12. All settings in one place

Every file and value of this setup on one page. Use it to check your game.

1. **In the game folder**
   - [`ReShade.ini`](files/amnesia-the-bunker/ReShade.ini) - copy it as it is ([step 4](#4-install-reshade))
     - `NeuralUplift=1`, `NRIntensity=1`, `NRGlobalTone=0.5`, `NRLocalTone=0.5`, `NRLocalStructure=0.6`, `NRUICorrection=0`, `KeyOverlay=35`
   - `dlss5-bridge.cfg` - the game makes it at the first start ([step 6](#6-add-dlss-5))
     - We changed only `vk_mirror=0`. The bridge wrote all other lines itself.
     - `stage=3` is DLSS 5 on, `stage=0` is off.
     - Our whole file, to compare:

   ```ini
   vk_mirror=0
   synth=0
   synth_after=0
   source=auto
   ofa_grid=2
   ofa_perf=20
   mv_sign_x=0
   mv_sign_y=0
   vk_present=0
   vk_sync=0
   stage=3
   mode=2
   skip_game=1
   flags=-1
   subrects=1
   reset_every=0
   pixels=0
   dred=1
   skip_exe=1
   unwrap=1
   ```

   - `BunkerDLAA.ini` - leave it as the mod made it. We changed nothing.
     - `MenuKey=36` means the **Home** key opens the DLAA menu.
   - `dbghelp.dll` - changed by `Patch-DLAA` ([step 5](#5-join-the-dlaa-mod-and-reshade)). The original stays as `dbghelp_original.dll`.
2. **The game options file**
   - Where: `Documents\My Games\Amnesia The Bunker\Main\<your name>_user_settings.cfg`
   - Close the game before you open it. The game writes this file when it closes.
   - Line `<Screen ...>`, the values from [step 7](#7-set-the-game-options):
     - `FullScreen="borderless"` - Display Mode Borderless
     - `Width="2560"` and `Height="1440"` - your monitor
     - `ResolutionScale="1.000000"` - Resolution Scale 100
     - `DynamicResolution="false"`
     - `Vsync="false"`
     - `RefreshRate="120"` - we had this with Framerate 120 FPS
     - `Gamma="1.200000"` - `Brightness` and `Contrast` stay at `1.000000`
   - Line `<Engine ...>`
     - `LimitFPS="true"` and `GameplayUpdateRate="120"` - we had these with Framerate 120 FPS
   - Line `<Graphics ...>`, all values on our PC:

     ```text
     TextureQuality="0"
     TextureFilter="2"
     TextureAnisotropy="16.000000"
     SSAOActive="true"
     SSAOQuality="0"
     DepthOfFieldQuality="2"
     BloomActive="true"
     WorldReflection="true"
     Refraction="true"
     ShadowsActive="true"
     ShadowQuality="2"
     ShadowResolution="2"
     ParallaxQuality="0"
     ParallaxEnabled="true"
     OcclusionTestLights="true"
     SkinShadingActive="true"
     FilmGrainActive="false"
     IrradianceSpecular="true"
     SphericalHarmonics="true"
     DirLightSliceNum="4"
     EdgeSmooth="false"
     ForceShaderModel3And4Off="false"
     UndergrowthQuality="0"
     TerrainTessellation="3"
     TerrainQuality="2"
     SkipReflection="false"
     SkipRefraction="false"
     SoftParticles="true"
     ```

     - The ones from step 7: `SSAOActive`, `TextureFilter` with `TextureAnisotropy`, and `FilmGrainActive`.

---

## Files we tested

| File | Version | SHA-256 |
|---|---|---|
| `renodx-dlss5.addon64` | 4.7 | `d5adf82eb44b065f4c590ac91fe824bab07afea0eb9f994bde936710c8593952` |
| `nvngx_dlssnr.dll` | 310.8.0 | `e16bcf15e16e13f527491cdf7845b2fe6521a738d8f7c9c721866a8496e1fc8e` |
| `dlss5-bridge.addon64` | 1.4.13-pre8 | `c4c8b5bc4b26b2b3f3bf2767cdb708546d62f7d0bbb63d24e940c736da9efe26` |
| `ReShade64.dll` | 6.8.0 Addon | `0cee63f9c9f13f3ac909c5b4903f4dbb4b719a7ab3b4f13b0deaf83c814b94f7` |
| `dbghelp.dll` (before the patch) | 1.3.1 | `4380872606f31f3f010295d3735a1cec00114044a7aa3fd71fc1d377a237b326` |

The [README](README.md#is-my-download-the-right-file) shows how to check a file.
