# Amnesia: The Bunker - DLSS 5 guide

This guide adds DLSS 5 to Amnesia: The Bunker, one small step at a time.

## What you get

- DLSS 5.
- DLAA: cleaner edges.
- Better contact shadows: the small dark shadows where things touch.
- No game file is changed.

**Tested on:** Steam version, RTX 5070 Ti, driver 621.47, Windows 11.

**How fast it runs**

FPS means frames per second. A frame is one picture. More FPS is smoother.

W means watts. It shows how much power the graphics card uses.

| | FPS | Graphics card power |
|---|---|---|
| DLSS 5 off, 3200x1800 | 120 (the limit we set) | about 205 to 220 W |
| DLSS 5 on, 3200x1800 | 51 to 55 | about 300 W |
| DLSS 5 on, 2560x1440 | should be higher, not measured yet | - |

**Good to know**

- This game has no ray tracing or path tracing (very real light).
- There is no mod for ray tracing or path tracing either.
- In our dark test room, DLSS 5 on and off looked very similar.
- To see a difference, compare hands, guns and walls.
- We built this setup step by step on one PC.
- We have not repeated it on a fresh copy of the game.

---

## Before you start

Check that you have all of these:

- [ ] Amnesia: The Bunker on Steam.
- [ ] About 18 GB of free space on another drive, for a backup.
- [ ] A free Nexus Mods account.
- [ ] A free Discord account.
- [ ] File endings turned on (see below).

**Turn on file endings**

1. Open File Explorer.
2. Click **View > Show > File name extensions**.
   - 💡 Why: now you can see if a file is `ReShade.ini` or `ReShade.ini.txt`.

---

## Words you will see

- **Game folder**: the folder where the game is installed.
- **Zip file**: one file with many files packed inside.
- **Notepad**: a simple program for text files. It comes with Windows.
- **Mod**: a fan-made extra that changes a game.
- **ReShade**: a free tool that loads add-ons into a game.
- **Add-on**: an extra file that ReShade loads. Its name ends in `.addon64`.
- **DLSS 5**: NVIDIA's newest picture tool. It redraws light and small details.
- **DLAA**: NVIDIA's tool for cleaner edges.

---

## Step 1: Download the files

You need five downloads.

### Download 1: DLAA and CORTAO 1.3.1

This mod gives the game NVIDIA DLAA.
DLSS 5 needs it, because the game has no DLSS of its own.

1. Open [Nexus Mods, mod 55](https://www.nexusmods.com/amnesiathebunker/mods/55?tab=files).
2. Log in. The account is free.
3. Click the orange button **Manual** at the top.
4. Click **Slow download**. It is free.

### Download 2: ReShade 6.8.0, the Addon version

ReShade loads the two add-ons from downloads 3 and 4.

1. Click this [direct download from reshade.me](https://reshade.me/downloads/ReShade_Setup_6.8.0_Addon.exe).
   - ⚠️ Careful: the normal ReShade without "Addon" does not work.

### Download 3: dlss5-bridge.addon64, version 1.4.13-pre8

This add-on is a bridge. It carries the picture from the DLAA mod to DLSS 5.
The DLAA mod uses DirectX 11. DLSS 5 uses DirectX 12.

1. Click this [direct download](https://github.com/NIGos/dlss5-bridge/releases/download/v1.4.13-pre8/dlss5-bridge.addon64).

You can also use the [page of the author, NIGos](https://github.com/NIGos/dlss5-bridge/releases/tag/v1.4.13-pre8).

### Download 4: renodx-dlss5.addon64 and nvngx_dlssnr.dll (310.8.0)

The first file switches DLSS 5 on.
The second file is NVIDIA's DLSS 5 itself.

1. Open the [RenoDX Discord](https://discord.com/invite/renodx). The account is free.
2. Join the server.
3. Click the search box of the server.
4. Type the file name, for example `renodx-dlss5.addon64`.
5. Pick the version from the list in [Files we tested](#files-we-tested).
6. Download both files.
7. [Check both files](README.md#is-my-download-the-right-file) before you use them.
   - 💡 Why: so you know you have the same version we tested.

### Download 5: The files of this guide

`Patch-DLAA` joins the DLAA mod and ReShade.
`ReShade.ini` holds the DLSS 5 strength.

1. Click [download this repo as a zip](https://github.com/HrithikRaj1999/install-game-mod-dlss5/archive/refs/heads/main.zip).
2. Unpack the zip: right-click it and click **Extract All**.
3. Click **Extract**.
4. Open the folder `files\amnesia-the-bunker`.

---

## Step 2: Get the game ready

### Find the game folder

1. Open Steam.
2. Right-click the game in your library.
3. Click **Manage > Browse local files**.
   - ✅ Check: you see `AmnesiaTheBunker.exe`.

This folder is **the game folder**. This guide uses it a lot.

### Make a backup

1. Press **Alt + Up** to go one folder up.
   - ✅ Check: you now see the game folder itself.
2. Right-click the game folder and click **Copy**.
3. Open a folder on another drive.
4. Right-click an empty spot and click **Paste**. It is about 18 GB.
   - 💡 Why: you can always go back.
5. Copy this folder in the same way: `Documents\My Games\Amnesia The Bunker`
   - 💡 Why: it keeps your saves and settings safe.

### Start the game once

1. Start the game.
2. Wait for the main menu.
3. Close the game.
   - 💡 Why: the game now writes its settings file. You need it later.

---

## Step 3: Install the DLAA mod

### Unpack the mod

1. Right-click the DLAA zip and click **Extract All**.
2. Click **Browse** and pick the game folder.
3. Click **Extract**.
   - ✅ Check: next to `AmnesiaTheBunker.exe` you now see three new things.

| New thing | What it is |
|---|---|
| `dbghelp.dll` | the mod |
| `BunkerDLAA.ini` | its settings |
| `BunkerDLAA` | a folder with NVIDIA's DLSS file |

### Copy one file

1. Open the `BunkerDLAA` folder.
2. Copy `nvngx_dlss.dll`.
3. Go back to the game folder.
4. Paste the file next to `AmnesiaTheBunker.exe`.
   - 💡 Why: the bridge looks for the file there.
   - ⚠️ Careful: without it, DLSS 5 cannot start.

### Leave the settings file alone

Do not change `BunkerDLAA.ini`. The mod's own values are the ones we use:

| Line | What it means |
|---|---|
| `[AntiAliasing] Mode=0` | DLAA is on (1 = off) |
| `[AmbientOcclusion] Mode=0` | better contact shadows are on (1 = the game's own) |
| `Samples=32` and `Rays=32` | best shadow quality (lower is faster) |
| `Intensity=1.50` | how dark the contact shadows are (lower is brighter) |

---

## Step 4: Install ReShade

### Run the ReShade setup

1. Double-click the ReShade Addon setup you downloaded.
2. Click **Browse** and choose `AmnesiaTheBunker.exe` in the game folder.
3. Choose **OpenGL**.
4. Skip the effect packages.
5. Finish the setup.
   - ✅ Check: the game folder now has a new file, `opengl32.dll`.

### Rename the ReShade file

This is the most important step.

1. Click `opengl32.dll` once.
2. Press **F2**.
3. Type `ReShade64.dll` as the new name.
4. Press **Enter**.
   - ✅ Check: the file is now called `ReShade64.dll`.

💡 Why: the name decides what ReShade can see.

| File name | What happens |
|---|---|
| `opengl32.dll` | ReShade sees only OpenGL. DLSS 5 stops after about 4 frames. |
| `dxgi.dll` | ReShade sees only DirectX. DLSS 5 stops after 1 frame. |
| `ReShade64.dll` | ReShade sees both, and DLSS 5 keeps running. |

### Copy the ReShade settings

1. Open the `files\amnesia-the-bunker` folder from Step 1.
2. Copy [`ReShade.ini`](files/amnesia-the-bunker/ReShade.ini).
3. Paste it into the game folder.
4. Click **Replace** when Windows asks.
   - 💡 Why: our file replaces the old one.

You do not need to change anything in it. This is what it holds:

| Line | What it means |
|---|---|
| `KeyOverlay=35` | The **End** key opens ReShade. The DLAA mod already uses **Home**. |
| `NeuralUplift=1` | DLSS 5 is on (0 = off) |
| `NRIntensity=1` | total strength, 1 = full |
| `NRGlobalTone=0.5` | how much DLSS 5 may change the brightness of the whole picture. 1 can look dim. |
| `NRLocalTone=0.5` | the same for small areas of light and shadow |
| `NRLocalStructure=0.6` | how much it redraws small details. 1 can look waxy. |
| `NRUICorrection=0` | no extra work for the menus, because the mod runs before they are drawn |

---

## Step 5: Join the DLAA mod and ReShade

ReShade has a new name now. The game does not load it by itself.
A small tool tells the DLAA mod to load it.

1. Open the `files\amnesia-the-bunker` folder again.
2. Copy [`Patch-DLAA.bat`](files/amnesia-the-bunker/Patch-DLAA.bat) and [`Patch-DLAA.ps1`](files/amnesia-the-bunker/Patch-DLAA.ps1).
3. Paste both files into the game folder.
4. Double-click `Patch-DLAA.bat`.
   - ✅ Check: it says `DONE. The DLAA mod now loads ReShade64.dll too.`
   - ⚠️ Careful: if Windows warns you, open `Patch-DLAA.ps1` with Notepad first.
   - 💡 Why: there you can read everything the tool does.

To open a file with Notepad: right-click it, click **Open with**, then **Notepad**.

**What the tool changes**

- It changes one entry in the mod's `dbghelp.dll`. Nothing else.
- It keeps the original as `dbghelp_original.dll`.

---

## Step 6: Add DLSS 5

### Copy the DLSS 5 files

1. Copy `dlss5-bridge.addon64`, `renodx-dlss5.addon64` and `nvngx_dlssnr.dll` into the game folder.
   - 💡 Why: these are downloads 3 and 4 from Step 1.

### Start the game once

1. Start the game.
2. Wait for the main menu.
3. Close the game.
   - 💡 Why: the bridge now writes its settings file `dlss5-bridge.cfg`.

### Change one line

1. Right-click `dlss5-bridge.cfg` in the game folder.
2. Click **Open with**, then **Notepad**.
3. Find the line `vk_mirror=1`.
4. Change `vk_mirror=1` to `vk_mirror=0`.
   - 💡 Why: it switches off the Vulkan part. This game does not use it.
   - ⚠️ Careful: with `vk_mirror=1`, DLSS 5 was sometimes thrown out at game start.
5. Find the line `stage=3`.
6. Make sure it says `stage=3`.
   - 💡 Why: 3 = DLSS 5 on, 0 = DLSS 5 off.
7. Save the file: press **Ctrl + S**.
8. Close Notepad.

---

## Step 7: Set the game options

1. Start the game.
2. Open **Options**.

### Display

1. Set **Resolution** to the real resolution of your monitor, for example `2560 x 1440`.
2. Set **Resolution Scale** to `100`.
   - 💡 Why: 100 is your real resolution.
   - ⚠️ Careful: higher values look a little cleaner, but cost many FPS.
   - ⚠️ Careful: on a 2560 x 1440 monitor, 130 already means 3200x1800.
3. Set **Dynamic Resolution** to `Off`.
   - 💡 Why: the picture stays equally sharp all the time.
4. Set **Display Mode** to `Borderless`.
   - 💡 Why: switching to other windows is safer.
   - ⚠️ Careful: we saw a black screen in Fullscreen.
5. Set **V-Sync** to `Off`.
   - 💡 Why: less mouse delay.
   - ⚠️ Careful: choose `On` if you see torn lines in the picture.
6. Set **Framerate** to `120 FPS`.
   - 💡 Why: it lifts the usual 60 FPS limit.
   - ⚠️ Careful: do not go much higher. Players report physics problems.

### Graphics

1. Set **SSAO** to `On`.
   - 💡 Why: the mod's better contact shadows replace SSAO. So it must be on.
2. Set **Texture Filter** to the highest **AF** value (x16).
   - 💡 Why: floors and walls stay sharp at an angle.
3. Set **Film Grain** to `Off`.
   - 💡 Why: it removes the noise from the picture.

### Gamma (brightness)

We use exactly `1.2`. The normal value is `1.0`.

💡 Why: it makes dark places brighter.
The first level, a trench at night, is almost black even without mods.

**The easy way**

1. Open **Setup Gamma**.
2. Move the slider a little to the right.

**The exact way**

1. Close the game.
   - ⚠️ Careful: the game overwrites this file when it closes.
2. Open this file with Notepad: `Documents\My Games\Amnesia The Bunker\Main\<your name>_user_settings.cfg`
3. Find `Gamma="1.000000"`.
4. Change `Gamma="1.000000"` to `Gamma="1.200000"`.
   - 💡 Why: this is gamma 1.2.
5. Save the file: press **Ctrl + S**.

---

## Check that DLSS 5 works

1. Play for a minute.
2. Close the game.
3. Open `ReShade.log` in the game folder with Notepad.
4. Look for one of the lines below.

| You see | What it means | What to do |
|---|---|---|
| a line with `inline feature 18 evaluation succeeded (count=60` | Good. DLSS 5 ran for 60 frames and keeps going. | Nothing. Enjoy the game. |
| only a line with `count=1` | Not enough. DLSS 5 started once and stopped. | Repeat [Step 4](#step-4-install-reshade) and [Step 5](#step-5-join-the-dlaa-mod-and-reshade). |
| a line with `workset pool exhausted` | Bad. ReShade has the wrong name. | Repeat the rename in [Step 4](#step-4-install-reshade). |

**Another way to check**

- Look at your graphics card while you play.
- With DLSS 5 on, the power use jumps.
- On our RTX 5070 Ti it went from about 205 to 300 W.

---

## Switch DLSS 5 on and off

The game can stay open for this.

1. Open `dlss5-bridge.cfg` with Notepad.
2. Change `stage=3` to `stage=0`.
   - 💡 Why: `stage=0` is off. `stage=3` is on.
3. Save the file: press **Ctrl + S**.
4. Wait about 2 seconds. No restart is needed.

To switch DLSS 5 on again, change `stage=0` back to `stage=3`.

---

## If something goes wrong

### The game does not start

1. Delete `dbghelp.dll` and `ReShade64.dll` from the game folder.
   - 💡 Why: then all mods are off.
2. Start again at [Step 3](#step-3-install-the-dlaa-mod).

### The picture is very dark

1. Raise **Gamma** a little.
2. Press **Home** in the game.
   - 💡 Why: **Home** opens the DLAA menu.
3. Find **Intensity** under **Ambient occlusion**.
4. Change `1.50` to `1.00`.
   - 💡 Why: lower is brighter.

### Low FPS

1. Set **Resolution Scale** to `100`.
2. Still slow? Change `stage=3` to `stage=0` in `dlss5-bridge.cfg`.
   - 💡 Why: DLAA stays on, and the game is much faster.

### The whole screen is black

1. Wait. The game fades from black when it loads a level.
2. Set **Display Mode** to `Borderless`.

### The game freezes when you quit

- With the mods, the game can stop responding after you click **Quit**.
- Windows closes it after a few seconds.
- It happens at the very end only, after the game has saved.
- In our test it never froze while playing (1 h 40 min).

---

## Remove everything

1. Open the game folder.
2. Delete all the files in the list below.
3. Start the game and set **Gamma** back to the middle.

**Files to delete from the game folder**

- DLAA mod: `dbghelp.dll`, `dbghelp_original.dll`, `BunkerDLAA.ini`, `BunkerDLAA.log`, the `BunkerDLAA` folder
- ReShade: `ReShade64.dll`, `ReShade.ini`, `ReShade.log`, `ReShadePreset.ini`
- Bridge: `dlss5-bridge.addon64`, `dlss5-bridge.cfg`, `dlss5-bridge.log`
- DLSS files: `renodx-dlss5.addon64`, `nvngx_dlssnr.dll`, `nvngx_dlss.dll`
- Patch tool: `Patch-DLAA.bat`, `Patch-DLAA.ps1`

---

## All settings in one place

This part is for checking. It shows every file and value of this setup.

### In the game folder

**[`ReShade.ini`](files/amnesia-the-bunker/ReShade.ini)**

- Copy it as it is ([Step 4](#step-4-install-reshade)).
- `NeuralUplift=1`, `NRIntensity=1`, `NRGlobalTone=0.5`, `NRLocalTone=0.5`, `NRLocalStructure=0.6`, `NRUICorrection=0`, `KeyOverlay=35`

**`dlss5-bridge.cfg`**

- The game makes it at the first start ([Step 6](#step-6-add-dlss-5)).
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

**`BunkerDLAA.ini`**

- Leave it as the mod made it. We changed nothing.
- `MenuKey=36` means the **Home** key opens the DLAA menu.

**`dbghelp.dll`**

- `Patch-DLAA` changes it ([Step 5](#step-5-join-the-dlaa-mod-and-reshade)).
- The original stays as `dbghelp_original.dll`.

### The game options file

- Where: `Documents\My Games\Amnesia The Bunker\Main\<your name>_user_settings.cfg`
- Close the game before you open it. The game writes this file when it closes.

**Line `<Screen ...>`** (the values from [Step 7](#step-7-set-the-game-options))

| Value | What it means |
|---|---|
| `FullScreen="borderless"` | Display Mode Borderless |
| `Width="2560"` and `Height="1440"` | your monitor |
| `ResolutionScale="1.000000"` | Resolution Scale 100 |
| `DynamicResolution="false"` | Dynamic Resolution Off |
| `Vsync="false"` | V-Sync Off |
| `RefreshRate="120"` | we had this with Framerate 120 FPS |
| `Gamma="1.200000"` | Gamma 1.2. `Brightness` and `Contrast` stay at `1.000000`. |

**Line `<Engine ...>`**

- `LimitFPS="true"` and `GameplayUpdateRate="120"`: we had these with Framerate 120 FPS.

**Line `<Graphics ...>`** (all values on our PC)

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

The ones from Step 7: `SSAOActive`, `TextureFilter` with `TextureAnisotropy`, and `FilmGrainActive`.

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
