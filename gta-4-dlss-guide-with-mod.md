# GTA IV: The Complete Edition - path tracing and DLSS 5 guide

This guide makes GTA IV look much more real.

**What you get:** real path tracing (RTX Remix), DLSS 5, frame generation and better textures. A new Niko is optional.

**We tested it on:** version 1.2.0.59, RTX 5070 Ti, driver 621.47, Windows 11, 2560x1440.

**How smooth it runs:** about 57 to 69 FPS in short tests. FPS means pictures per second. More is smoother.

The HD textures and the new Niko cost a few FPS.

## Before you start

Check these things first:

- [ ] You have GTA IV: The Complete Edition, version **1.2.0.59**.
- [ ] You got it from Steam or the Rockstar launcher.
- [ ] You have an RTX 5070 or faster. Then you get everything.
- [ ] Slower card? This is what changes:
  - RTX 5060: we switch DLSS 5 off, to keep the game smooth.
  - RTX 40: no DLSS 5.
  - RTX 20 and 30: no DLSS 5 and no frame generation.
- [ ] You have about 12 GB of free space.
- [ ] For the HD textures, you have 17 GB more.

## Words you will see

- **Game folder** - the folder where GTA IV is installed. You see the file `GTAIV.exe` in it.
- **Zip file** - one file with many files packed inside. You open or unpack it to get them.
- **Notepad** - the simple text program that comes with Windows.
- **Mod** - an add-on made by fans. It changes the game.
- **Path tracing** - a way to draw light like in real life. Light bounces off walls, glass and water.
- **RTX Remix** - a tool from NVIDIA. It brings path tracing to old games.
- **DLSS and DLSS 5** - smart NVIDIA tricks. DLSS makes the game faster. DLSS 5 improves details, light and colour.
- **Frame generation** - your graphics card adds extra pictures between the real ones. The game looks smoother.

## Pick a way

There are two ways. Both give you the same result.

| Way | For whom |
|---|---|
| [A. One click](#way-a-one-click) | Everyone. We tested this way. |
| [B. By hand](#way-b-by-hand) | You want to see and understand every change. It has the same steps as way A. |

⚠️ **Honest note:** we installed our game with way A.

Then we compared every file and value of way B with that game.

But nobody has done way B by hand from the start yet.

---

# Way A: one click

1. Click [Download the installer as a zip](https://github.com/HrithikRaj1999/gta-4-dlss5-setup-ray-path-tracing-enabled/archive/refs/heads/main.zip). It comes from [this GitHub page](https://github.com/HrithikRaj1999/gta-4-dlss5-setup-ray-path-tracing-enabled).
2. Unpack the zip. Right-click it and click **Extract All**, then **Extract**.
   - ✅ Check: you see a new folder next to the zip.
3. Clear the GTA IV launch options in Steam:
   1. In Steam, right-click GTA IV and click **Properties**.
   2. Click **General**.
   3. Delete all text in the box **Launch Options**.
   - 💡 Why: launch options are extra start commands. The mod uses its own file `commandline.txt` for that.
4. Double-click `install_GTA_IV_DLSS5.exe`.
   - 💡 Why: it finds the game and downloads the mods from their makers (about 4.4 GB).
   - 💡 Then it writes all values from way B.
   - ⚠️ Careful: Windows may warn you, because the file is not signed.
   - ⚠️ If it does, click **More info**, then **Run anyway**.
5. Start the game. The first start takes a few minutes.
6. Leave the installer window open until you close the game once.
   - 💡 Why: the installer finishes the colours at that moment.
7. Copy [`GTAIV.EFLC.FusionFix.cfg`](files/gta-4/GTAIV.EFLC.FusionFix.cfg) into the folder `plugins` in the game folder. Click **Replace**.
   - 💡 Why: FusionFix (a mod that fixes old game bugs) then gets exactly our settings.
   - 💡 The installer sets only the car camera lines.

That is all! Go on to [Check that it works](#check-that-it-works).

---

# Way B: by hand

Here you do every step yourself. Do the steps in this order.

## Step 1: Download the files

Download these files. Keep them together in one folder.

1. Download two files from [xoxor4d on GitHub](https://github.com/xoxor4d/gta4-rtx/releases/tag/v1.8.0): the compatibility mod 1.8.0 and the Remix runtime 1.8.0.
   - [`GTAIV-Remix-CompatibilityMod-1.8.0.zip`](https://github.com/xoxor4d/gta4-rtx/releases/download/v1.8.0/GTAIV-Remix-CompatibilityMod-1.8.0.zip) (211 MB)
   - [`GTAIV-Remix-RemixRuntime-1.8.0.zip`](https://github.com/xoxor4d/gta4-rtx/releases/download/v1.8.0/GTAIV-Remix-RemixRuntime-1.8.0.zip) (532 MB)
   - 💡 Why: the compatibility mod gets the game ready for path tracing.
   - 💡 The Remix runtime is RTX Remix. It brings path tracing, DLSS, frame generation and DLSS 5.
2. Download the **base textures** from [gta4-rtx-base-mod on GitHub](https://codeload.github.com/xoxor4d/gta4-rtx-base-mod/zip/c8bad49d384a4f38d48276685cf7f02d2cf34bb4).
   - 💡 Why: they tell the mod which surfaces are metal, glass, water or lamps.
3. Download the **AutoPBR textures 1.1.0** (1.1 GB) from [Google Drive, linked by the mod author](https://drive.usercontent.google.com/download?id=1eaLnOcZI6n5CYMLwG_d0DWCzdxlinCsx&export=download&confirm=t).
   - 💡 Why: they add bumps and shine to all the other surfaces.
4. Optional: download the **HD textures**, A WARCACORTX 1.5 (7 GB), from [Nexus Mods, mod 858](https://www.nexusmods.com/gta4/mods/858?tab=files).
   1. Log in. The account is free.
   2. Click the orange button **Manual** at the top.
   3. Click **Slow download**. It is free.
   - 💡 Why: walls, roads and cars look sharper.
   - ⚠️ Careful: you need at least 10 GB of graphics memory.
5. Optional: download the **new Niko**, Back from Vice City 1.1, from [Nexus Mods, mod 1879](https://www.nexusmods.com/gta4/mods/1879?tab=files).
   1. Log in.
   2. Click the orange button **Manual** at the top.
   3. Click **Slow download**. It is free.
   - ⚠️ Careful: take both 1.1 files, the main file and "RTX Materials".
   - 💡 Why: Niko gets a new head, hair, beard, hands and clothes.
6. Download **the files of this guide**: [download the guide files as a zip](https://github.com/HrithikRaj1999/install-game-mod-dlss5/archive/refs/heads/main.zip).
   1. Unpack the zip. Right-click it and click **Extract All**.
   2. Open the folder `files\gta-4`.
   - 💡 Why: it holds the settings files for the next steps.

---

## Step 2: Get the game ready

1. Find the game folder.
   - **Steam:** right-click the game. Click **Manage > Browse local files**. Open `GTAIV`.
   - **Rockstar launcher:** open **Settings**. Click the game. Click **View installation folder**.
   - ✅ Check: you see the file `GTAIV.exe`. Then you are in the right place.
2. Check the game version.
   1. Right-click `GTAIV.exe` and click **Properties**.
   2. Click the tab **Details**.
   3. Make sure it says `1.2.0.59`.
3. Copy the whole game folder to another drive.
   - 💡 Why: this is your backup. You can always go back.
4. Clear the GTA IV launch options in Steam.
   1. In Steam, right-click the game and click **Properties**.
   2. Click **General**.
   3. Delete all text in the box **Launch Options**.
   - 💡 Why: the mod uses its own file `commandline.txt` instead.
5. Only if you already use the normal FusionFix mod: rename two things.
   1. Rename the folder `update` to `update_originalFF`.
   2. Rename `vulkan.dll` to `vulkan.dll.originalFF`.
   - 💡 Why: the RTX version of FusionFix cannot share these with the normal one.
   - 💡 To rename, click the item once and press **F2**. Type the new name and press **Enter**.

---

## Step 3: Copy the mods

Do these steps in this exact order. The order matters.

When Windows asks, always click **Replace**.

**How to copy everything inside a folder:**

- Open the folder and press **Ctrl + A**. This selects everything.
- Press **Ctrl + C** to copy.
- Open the game folder and press **Ctrl + V** to paste.

Now copy the mods:

1. Open `GTAIV-Remix-CompatibilityMod-1.8.0.zip`. Double-click it to look inside.
2. Copy everything inside `GTAIV-Remix-CompatibilityMod` into the game folder.
   - 💡 Why: this is the mod itself.
3. Copy everything inside `_installer_options\FusionFix_RTXRemixFork` into the game folder.
   - 💡 Why: this is FusionFix for RTX. It repairs many old bugs of the game.
4. Copy everything inside `_installer_options\mode_fullscreen` into the game folder.
   - 💡 Why: the game then runs in a borderless window that fills the screen.
5. Open `GTAIV-Remix-RemixRuntime-1.8.0.zip`.
6. Copy the folder `.trex` into the game folder.
7. Only on Windows 10: open `.trex` and rename two files.
   1. Rename `rtxio.dll` to `rtxio_win11.dll`.
   2. Then rename `rtxio_win10.dll` to `rtxio.dll`.
8. Open `GTAIV-AutoPBR-1.1.0.zip`.
9. Copy the folder `rtx-remix` into the game folder.
   - ✅ Check: you now have `rtx-remix\mods\z_gta4rtx_autopbr`.
10. Open the base textures zip. Then open the folder `mods` in it.
11. Copy only the folder `gta4rtx` into `rtx-remix\mods` in the game folder.
    - ✅ Check: you now have `rtx-remix\mods\gta4rtx`.
12. Make three small text files in `rtx-remix\mods`. See below.

### Make the three text files

| File name | Text inside |
|---|---|
| `gta4rtx_commit.txt` | `c8bad49d384a4f38d48276685cf7f02d2cf34bb4` |
| `gta4rtx_delivery.txt` | `delivery=packaged` |
| `gta4rtx_autopbr_delivery.txt` | `delivery=packaged` |

💡 Why: they note which texture version you have and where it came from.

Do this for each file:

1. Open Notepad. Click **Start**, type `Notepad` and press **Enter**.
2. Type the text from the table. You can copy it from this page.
3. Press **Ctrl + S** to save.
4. Go to the folder `rtx-remix\mods` in your game folder.
5. Type the file name from the table in the box **File name**.
6. Click **Save**.

---

## Step 4: Graphics settings (`user.conf`)

**Copy [`user.conf`](files/gta-4/user.conf) into the game folder.** Click **Replace** if Windows asks.

✅ That is all for this step. The list below only explains each line.

"before" shows the value the mod had.

1. **DLSS and frame generation**
   - `rtx.graphicsPreset = 4` - "Custom", so Remix keeps our values
   - `rtx.dlssPreset = 2` - "Custom", so the next line counts
   - `rtx.qualityDLSS = 3` (before: 4, automatic) - DLSS Quality, the sharpest picture
     - 2 = Balanced, 1 = Performance. Lower is faster.
   - `rtx.rayreconstruction.preset = 5` - preset E, removes the grainy noise from path tracing
   - `rtx.dlfg.enable = True` (before: False) - frame generation on
   - `rtx.frameGenerationType = 1` - uses NVIDIA's DLSS frame generation
2. **DLSS 5**
   - `rtx.neuralUplift.enable = True` - DLSS 5 on
   - `rtx.neuralUplift.model = 1` - Model B
   - `rtx.neuralUplift.structuralStrength = 1` - full strength for details
   - `rtx.neuralUplift.toneStrength = 1` - full strength for light and colour
   - `rtx.neuralUplift.skinStructureStrength = -1` - natural faces. With 1, people looked like robots.
3. **Light**
   - `rtx.pathMinBounces = 1` (before: 0) - light bounces at least once
   - `rtx.pathMaxBounces = 4` (before: 2) - light bounces up to 4 times, so dark corners look more real
     - More bounces cost a lot of FPS. 8 was too slow for us.
   - `rtx.di.initialSampleCount = 64` (before: 30) - checks more lamps per pixel, so light at night is cleaner
   - `rtx.di.enableBestLightSampling = False` (before: True) - turns off one extra step of picking lamps
   - `rtx.enableTransmissionApproximationInIndirectRays = False` (before: True) - real glass in reflections, not a shortcut
4. **Light memory** (the mod learns how light spreads in a place)
   - `rtx.neuralRadianceCache.qualityPreset = 2` (before: 1) - one quality level higher
   - `rtx.neuralRadianceCache.trainingMaxPathBounces = 9` (before: 7) - learns from longer light paths
   - `rtx.neuralRadianceCache.targetNumTrainingIterations = 4` (before: 3) - learns a little more for each picture
   - `rtx.neuralRadianceCache.smallestResolvableFeatureSizeMeters = 0.01` (before: 0.04) - keeps light details down to 1 cm
   - `rtx.neuralRadianceCache.terminationHeuristicThreshold = 0.1` (before: 0.03) - decides when a light ray may stop early
5. **Textures and sharpness**
   - `rtx.texturemanager.budgetPercentageOfAvailableVram = 90` (before: 50) - textures may use 90% of the graphics memory
     - Stutter? Use `60`.
   - `rtx.maxAnisotropySamples = 16` (before: 8) - roads stay sharp far away
   - `rtx.upscalingMipBias = -0.5` (before: 0) - sharper textures. Flickering? Use `0`.
   - `rtx.sharpening.sharpness = 0.4` (before: 0.3) - a little sharper picture
6. **Colours**
   - `rtx.tonemap.saturation = 1` (before: 0.878769) - full, natural colours
   - `rtx.tonemap.psycho17.exposure = 1.09` - a little brighter
   - `rtx.tonemap.psycho17.contrast = 1.03` - a little more contrast
   - `rtx.tonemap.psycho17.highlights = 1.2` - brighter lamps and sun
   - `rtx.tonemap.psycho17.shadows = 0.96` - fine-tunes dark areas, 1 = no change
   - `rtx.tonemap.psycho17.purityScale = 1.1` - slightly stronger colours
   - `rtx.tonemap.psycho17.gamutCompressionMode = 1` - keeps very strong colours clean

### Slower cards

We did not test these values. They are only starting values.

How to change `user.conf`:

1. Right-click `user.conf` in the game folder.
2. Click **Open with**, then **Notepad**.
3. Change the lines for your card. You find them below.
4. Press **Ctrl + S** to save.

The lines for your card:

1. **About RTX 4070 or RTX 5070** (not the 5070 Ti)
   - Only on the RTX 4070: change `rtx.neuralUplift.enable = True` to `rtx.neuralUplift.enable = False`.
   - Change `rtx.qualityDLSS = 3` to `rtx.qualityDLSS = 2`.
   - Change `rtx.pathMaxBounces = 4` to `rtx.pathMaxBounces = 3`.
   - Delete all 5 lines that start with `rtx.neuralRadianceCache`.
2. **About RTX 4060 or RTX 5060**
   - Do the same as above, but use `rtx.qualityDLSS = 1`.
   - On both cards: change to `rtx.neuralUplift.enable = False`.
   - Also delete these lines: `rtx.pathMaxBounces`, `rtx.pathMinBounces`, `rtx.di.initialSampleCount`, `rtx.enableTransmissionApproximationInIndirectRays`.
3. **RTX 20 and 30**
   - Do the same as for the RTX 4060.
   - Also change `rtx.dlfg.enable = True` to `rtx.dlfg.enable = False`.
   - Also change `rtx.frameGenerationType = 1` to `rtx.frameGenerationType = 0`.
4. **Graphics memory** (`rtx.texturemanager.budgetPercentageOfAvailableVram`)
   - 16 GB or more: `90`
   - 10 to 12 GB: `70`
   - 8 GB: `50`, and delete the line `rtx.upscalingMipBias`

---

## Step 5: Car camera

**Copy [`GTAIV.EFLC.FusionFix.cfg`](files/gta-4/GTAIV.EFLC.FusionFix.cfg) into the folder `plugins` in the game folder.** Click **Replace**.

- 💡 Why: FusionFix then gets exactly the same settings as our game.

✅ That is all for this step. Below you see what is in the file.

**The car camera lines** (below `[MISC]`):

- `CenteredVehCam = 1` - the camera stays right behind the car (0 = a little to the side)
- `CameraTurnSpeedKBInCar = 7` - with the mouse, it swings back at full speed (0 = slow, 7 = fastest)
- `CameraTurnSpeedPadInCar = 7` - the same with a controller
- `DelayBeforeCenteringCameraKBInCar = 0` - with the mouse, it swings back right away
- `DelayBeforeCenteringCameraPadInCar = 0` - the same with a controller

**Lines that come from the mod:**

- `Windowed = 1` and `BorderlessWindowed = 1` - a borderless window
- `SkipIntro = 1` - skips the intro videos
- `RawInput = 1` - direct mouse control

You can also change the camera in the game: **Esc > Controls**.

---

## Step 6: Blue sky and clear air

The sunny weather of the mod has too much haze. So the sky looks grey. Here you fix that.

1. Open the folder `rtx_comp\weather_presets` in the game folder.
2. Open `sunny_windy.conf` with Notepad. Right-click it, click **Open with**, then **Notepad**.
3. Press **Ctrl + F** and search for the first name in the list below.
4. Change only the numbers. Change the **Old** numbers to the **New** numbers.
5. Do this for every name under that file.
6. Press **Ctrl + S** to save.
7. Do the same for `sunny.conf` and `clear.conf`.

**What to change:**

1. **`sunny_windy.conf`**
   - `partlyCloudy_airDensity`
     - Old: `4.3500`
     - New: `1.0000`
     - What it does: normal air. The old air was more than 4 times too thick.
   - `partlyCloudy_aerosolDensity`
     - Old: `0.8500`
     - New: `0.5000`
     - What it does: less dust in the air.
   - `partlyCloudy_cloudAerialHazePerKm`
     - Old: `0.2500`
     - New: `0.1000`
     - What it does: less haze in front of the clouds.
   - `partlyCloudy_sunIlluminance`
     - Old: `19.5000, 17.0000, 17.0000`
     - New: `17.0000, 18.8000, 24.0000`
     - What it does: white sunlight instead of brown. The numbers are red, green and blue.
   - `partlyCloudy_skyIndirectRadianceScale`
     - Old: `1.5000`
     - New: `1.0000`
     - What it does: normal strength for the light from the sky.
   - `partlyCloudy_transmittanceMeasurementDistanceMeters`
     - Old: `87.7854`
     - New: `141.4213`
     - What it does: you can see farther through the air.
   - `partlyCloudy_volumetricConsumerGain`
     - Old: `1.0000`
     - New: `0.2000`
     - What it does: the haze no longer glows.
2. **`sunny.conf`**
   - `smoggy_rayleighScattering`
     - Old: `0.0132, 0.0226, 0.0461`
     - New: `0.0058, 0.0135, 0.0331`
     - What it does: the values of real air, so the sky turns blue.
   - `smoggy_sunIlluminance`
     - Old: `19.0000, 18.5000, 17.0000`
     - New: `17.5000, 18.8000, 22.0000`
     - What it does: whiter sunlight.
   - `smoggy_cloudAerialHazePerKm`
     - Old: `0.1500`
     - New: `0.1000`
     - What it does: less haze in front of the clouds.
3. **`clear.conf`**
   - `clear_aerosolDensity`
     - Old: `1.3500`
     - New: `0.8000`
     - What it does: less dust in the air.
   - `clear_sunIlluminance`
     - Old: `20.0000, 20.0000, 20.0000`
     - New: `18.0000, 19.2000, 22.0000`
     - What it does: a bit cooler, more natural sunlight.

Do not change rain, fog and storm. They stay as the author made them.

---

## Step 7: Shinier cars

1. Copy [`a_dlss5_cars.toml`](files/gta-4/a_dlss5_cars.toml) into `rtx_comp\addon_settings` in the game folder.
   - 💡 Why: a little dirt no longer makes the paint dull.

The file holds one value: `vehicle_dirt_expo = 6.00` (before: 3.00). Higher is cleaner.

---

## Step 8: First start and colours

1. Start the game. The first start takes a few minutes.
2. Load a saved game or start a new one.
3. Close the game.
   - 💡 Why: the mod now writes its settings file, `comp_settings.toml`.
   - ⚠️ Careful: never create this file yourself. Then the game crashes at the start.
4. Open `rtx_comp\comp_settings.toml` with Notepad.
5. Change `timecycle_desaturation_enabled = true` to `timecycle_desaturation_enabled = false`.
   - 💡 Why: weather and time of day no longer wash out the colours.
6. Find `timecycle_colorcorrection_influence`. Make sure it says `timecycle_colorcorrection_influence = 2.00`.
   - ⚠️ Careful: do not change this line.
   - 💡 Why: it sets how bright the whole picture is.
   - 💡 `1.00` is about 40% darker. `0.00` gives a black screen.
7. Press **Ctrl + S** to save.

---

## Step 9: HD textures (optional)

Skip this step if you did not download the HD textures.

1. Unpack `A_WARCACORTX-1.5.rar`.
2. Copy the folder `A_WARCACORTX` into `rtx-remix\mods`.
3. Copy the folder `0_dlss5_hd_fixes` from [`files/gta-4`](files/gta-4) into `rtx-remix\mods`.
   - 💡 Why: the pack makes some cars look like mirrors. This small fix brings the paint back.
   - ⚠️ Careful: keep the name. The `0` at the start makes it win over the pack.

The fix has two values:

- `metallic_constant = 0` - the paint is not bare metal
- `reflection_roughness_constant = 0.045` - smooth and shiny, but not a mirror

---

## Step 10: New Niko (optional)

Skip this step if you did not download the new Niko.

1. Open the main file (1.1).
2. Open the folder `Back from Vice City 1.1\GTA IV files` in it.
3. Copy everything inside into `update\pc\models\cdimages` in the game folder.
   - ✅ Check: you now see `playerped.rpf` and `pedprops.img` there.
   - 💡 Your original Niko in the folder `pc` is not changed.
4. Open the "RTX Materials" file (1.1).
5. Open the folder `Back from Vice City 1.1 RTX` in it.
6. Copy the folders `0_NikoGTA6` and `0_NikoGTA6Young` into `rtx-remix\mods`.
   - 💡 Why: they give him real skin and hair. Without them he looks plain.

---

# Check that it works

1. Start the game.
2. Press **Alt + X** in the game.
   - 💡 Why: this opens all graphics settings.
3. Click the tab **General**.
4. Make sure you see this:
   - **DLSS Mode:** Quality
   - **Frame generation:** DLSS, 2x
   - **DLSS-NR** (this is DLSS 5): on, Model B
5. Did you change something? Click **Save Settings**.

**Other keys**

- **F4** - the menu of the mod
- **Esc > Controls** - the camera

---

# If something goes wrong

Most fixes are in `user.conf` in the game folder. Open it with Notepad. Change the line. Save with **Ctrl + S**.

1. **The game stutters or freezes for a moment**
   - Find `rtx.texturemanager.budgetPercentageOfAvailableVram`. Change `90` to `60`.
2. **Low FPS**
   1. Find `rtx.qualityDLSS`. Change `3` to `2`.
   2. Find `rtx.pathMaxBounces`. Change `4` to `2`.
3. **Textures flicker or look too sharp**
   - Find `rtx.upscalingMipBias`. Change it to `0`.
4. **The picture is black or very dark**
   1. Open `rtx_comp\comp_settings.toml` with Notepad.
   2. Make sure it says `timecycle_colorcorrection_influence = 2.00`.
   3. Restart the game.
5. **The game does not start**
   1. Install Microsoft's [DirectX End-User Runtimes (June 2010)](https://www.microsoft.com/en-us/download/details.aspx?id=8109).
   2. Make sure the game has no launch options in Steam.

---

# Play without the mod or remove it

1. **Switch the mod off for a while**
   - Double-click `_toggle-gta4-rtx.bat` in the game folder.
   - Double-click it again to switch the mod back on.
2. **Remove only the HD textures**
   - Delete `A_WARCACORTX` and `0_dlss5_hd_fixes` in `rtx-remix\mods`.
3. **Remove only the new Niko**
   - Delete `playerped.rpf` and `pedprops.img` in `update\pc\models\cdimages`.
   - Delete `0_NikoGTA6` and `0_NikoGTA6Young` in `rtx-remix\mods`.
4. **Remove everything**
   - Delete the game folder.
   - Put your backup copy back.

---

# All settings in one place

For experts: every file and value of way B on one page. Way A writes the same values.

All paths start in the game folder.

1. **`commandline.txt`** - from the mod, do not change ([Step 3](#step-3-copy-the-mods))
   - `-d3dst` `-availablevidmem 4096` `-nomemrestrict` `-forcer2vb` `-noswapdelay` `-noprecache`
   - These are start options of the mod. For example, more video memory for the game.
2. **`update\common\data\visualSettings.dat`** - from FusionFix for RTX, do not change. Car lights are less blinding:
   - `car.taillight.emissive.on` `9.00` (game: 15.00)
   - `car.indicator.emissive.on` `12.00` (game: 18.00)
   - `car.siren.intensity` `18.00` (game: 35.00)
3. **`rtx-remix\mods\gta4rtx_commit.txt`, `gta4rtx_delivery.txt`, `gta4rtx_autopbr_delivery.txt`** ([Step 3](#step-3-copy-the-mods))
   - Notes about the texture version. Do not change them.
4. **`user.conf`** - 32 lines. Copy [the file](files/gta-4/user.conf) as it is ([Step 4](#step-4-graphics-settings-userconf)).
   - Slower card? Change or delete the lines as in [Slower cards](#slower-cards).
5. **`plugins\GTAIV.EFLC.FusionFix.cfg`** - copy [the file](files/gta-4/GTAIV.EFLC.FusionFix.cfg) as it is ([Step 5](#step-5-car-camera)). Our changes in it:
   - `CenteredVehCam = 1`
   - `CameraTurnSpeedKBInCar = 7` and `CameraTurnSpeedPadInCar = 7`
   - `DelayBeforeCenteringCameraKBInCar = 0` and `DelayBeforeCenteringCameraPadInCar = 0`
6. **`rtx_comp\weather_presets\`**: `sunny_windy.conf`, `sunny.conf`, `clear.conf` ([Step 6](#step-6-blue-sky-and-clear-air))
   - The old and new value of every line are in Step 6.
7. **`rtx_comp\addon_settings\a_dlss5_cars.toml`** ([Step 7](#step-7-shinier-cars))
   - `vehicle_dirt_expo = 6.00`
8. **`rtx_comp\comp_settings.toml`**, after the first start ([Step 8](#step-8-first-start-and-colours))
   - `timecycle_desaturation_enabled = false`
   - `timecycle_colorcorrection_influence = 2.00` - only check it
9. **`rtx-remix\mods\0_dlss5_hd_fixes\mod.usda`**, only with the HD textures ([Step 9](#step-9-hd-textures-optional))
   - `metallic_constant = 0`
   - `reflection_roughness_constant = 0.045`

---

# Credits

- [gta4-rtx and the base textures](https://github.com/xoxor4d/gta4-rtx) by xoxor4d and contributors
- [FusionFix](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix) by ThirteenAG and contributors
- [A WARCACORTX](https://www.nexusmods.com/gta4/mods/858) by Warcaco
- [Back from Vice City](https://www.nexusmods.com/gta4/mods/1879) by Deezyyyy
- RTX Remix and DLSS by NVIDIA

Please download the mods only from these pages. The licence of gta4-rtx does not allow other people to upload it.
