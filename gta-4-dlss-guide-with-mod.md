# GTA IV: The Complete Edition - path tracing and DLSS 5 guide

Adds real path tracing (RTX Remix), DLSS 5, frame generation, better textures and an optional new Niko.

**Tested on:** version 1.2.0.59, RTX 5070 Ti, driver 621.47, Windows 11, 2560x1440.

**What you can expect:** about 57 to 69 FPS in short tests. The HD textures and the new Niko cost a few FPS.

**You need**

- GTA IV: The Complete Edition **1.2.0.59**, from Steam or the Rockstar launcher
- An RTX 5070 or faster for everything
  - RTX 5060: we switch DLSS 5 off, to keep the game smooth
  - RTX 40: no DLSS 5
  - RTX 20 and 30: no DLSS 5 and no frame generation
- About 12 GB of free space, and 17 GB more for the HD textures

There are two ways. Both give you the same result.

| Way | For whom |
|---|---|
| [A. One click](#way-a-one-click) | Everyone. We tested this way. |
| [B. By hand](#way-b-by-hand) | You want to see and understand every change. It has the same steps as way A. |

We installed the game with way A. Every file and value in way B was compared with that working game, but nobody has done way B by hand from the start yet.

---

# Way A: one click

1. [Download the installer as a zip](https://github.com/HrithikRaj1999/gta-4-dlss5-setup-ray-path-tracing-enabled/archive/refs/heads/main.zip) from [this repo](https://github.com/HrithikRaj1999/gta-4-dlss5-setup-ray-path-tracing-enabled).
2. Unpack the zip.
3. Remove all launch options of GTA IV in Steam.
   1. In Steam, right-click the game and choose **Properties > General**.
   2. Empty the box **Launch Options**.
   - Why: the mod uses its own file `commandline.txt`.
4. Double-click `install_GTA_IV_DLSS5.exe`.
   - What it does: finds the game, downloads the mods from their authors (about 4.4 GB) and writes all values from way B.
   - Windows may warn you, because the file is not signed. Choose **More info > Run anyway**.
5. Start the game. The first start takes a few minutes.
6. Leave the installer window open until you close the game once.
   - What it does: it finishes the colours then.

7. Copy [`GTAIV.EFLC.FusionFix.cfg`](files/gta-4/GTAIV.EFLC.FusionFix.cfg) into the folder `plugins` in the game folder. Choose **Replace**.
   - What it does: FusionFix gets exactly the same settings as our game. The installer sets only the car camera lines.

That is all. Continue with [Check that it works](#check-that-it-works).

---

# Way B: by hand

## 1. Download these files

1. **Compatibility mod 1.8.0 and Remix runtime 1.8.0**
   - Where: [xoxor4d on GitHub](https://github.com/xoxor4d/gta4-rtx/releases/tag/v1.8.0)
     - [`GTAIV-Remix-CompatibilityMod-1.8.0.zip`](https://github.com/xoxor4d/gta4-rtx/releases/download/v1.8.0/GTAIV-Remix-CompatibilityMod-1.8.0.zip) (211 MB)
     - [`GTAIV-Remix-RemixRuntime-1.8.0.zip`](https://github.com/xoxor4d/gta4-rtx/releases/download/v1.8.0/GTAIV-Remix-RemixRuntime-1.8.0.zip) (532 MB)
   - What they do: the first one prepares the game for path tracing. The second one is RTX Remix with path tracing, DLSS, frame generation and DLSS 5.
2. **Base textures**
   - Where: [gta4-rtx-base-mod on GitHub](https://codeload.github.com/xoxor4d/gta4-rtx-base-mod/zip/c8bad49d384a4f38d48276685cf7f02d2cf34bb4)
   - What it does: tells the mod which surfaces are metal, glass, water or lamps.
3. **AutoPBR textures 1.1.0**
   - Where: [Google Drive, linked by the mod author](https://drive.usercontent.google.com/download?id=1eaLnOcZI6n5CYMLwG_d0DWCzdxlinCsx&export=download&confirm=t) (1.1 GB)
   - What it does: adds bumps and shine to the rest of the surfaces.
4. **Optional: HD textures**, A WARCACORTX 1.5 (7 GB)
   - Where: [Nexus Mods, mod 858](https://www.nexusmods.com/gta4/mods/858?tab=files) (free login)
   - How:
     1. Log in.
     2. Click the orange button **Manual** at the top, then **Slow download**. It is free.
   - What it does: sharper walls, roads and cars. You need at least 10 GB of graphics memory.
5. **Optional: new Niko**, Back from Vice City 1.1
   - Where: [Nexus Mods, mod 1879](https://www.nexusmods.com/gta4/mods/1879?tab=files). Take both 1.1 files, the main file and "RTX Materials".
   - How:
     1. Log in.
     2. Click the orange button **Manual** at the top, then **Slow download**. It is free.
   - What it does: new head, hair, beard, hands and clothes.
6. **The files of this guide**
   - Where: [download this repo as a zip](https://github.com/HrithikRaj1999/install-game-mod-dlss5/archive/refs/heads/main.zip)
   - How:
     1. Click the link above and unpack the zip.
     2. Open the folder `files\gta-4`.

---

## 2. Prepare the game

1. **Find the game folder**
   - Steam: right-click the game, choose **Manage > Browse local files** and open `GTAIV`.
   - Rockstar launcher: open **Settings**, click the game and choose **View installation folder**.
   - You are in the right place when you see `GTAIV.exe`.
2. **Check the version**
   1. Right-click `GTAIV.exe` and choose **Properties > Details**.
   2. It must say `1.2.0.59`.
3. **Copy the whole folder to another drive**
   - What it does: you can always go back.
4. **Remove all launch options of GTA IV in Steam**
   1. In Steam, right-click the game and choose **Properties > General**.
   2. Empty the box **Launch Options**.
   - Why: the mod uses its own file `commandline.txt`.
5. **Only if you already use the normal FusionFix mod**
   - Rename the folder `update` to `update_originalFF`.
   - Rename `vulkan.dll` to `vulkan.dll.originalFF`.
   - Why: the RTX version of FusionFix cannot share these with the normal one.

---

## 3. Copy the mods

The order matters. Always choose **Replace**.

1. **Open `GTAIV-Remix-CompatibilityMod-1.8.0.zip`** and copy three things into the game folder, in this order:
   1. Everything inside `GTAIV-Remix-CompatibilityMod`
      - What it is: the mod itself.
   2. Everything inside `_installer_options\FusionFix_RTXRemixFork`
      - What it is: FusionFix for RTX. It repairs many old bugs of the game.
   3. Everything inside `_installer_options\mode_fullscreen`
      - What it is: a borderless window that fills the screen.
2. **Open `GTAIV-Remix-RemixRuntime-1.8.0.zip`**
   - Copy the folder `.trex` into the game folder.
   - **Only on Windows 10:** open `.trex` and rename two files:
     1. `rtxio.dll` to `rtxio_win11.dll`
     2. `rtxio_win10.dll` to `rtxio.dll`
3. **Open `GTAIV-AutoPBR-1.1.0.zip`**
   - Copy the folder `rtx-remix` into the game folder.
   - Check: you now have `rtx-remix\mods\z_gta4rtx_autopbr`.
4. **Open the base textures zip**
   - Open the folder `mods` and copy only the folder `gta4rtx`
   - Into: `rtx-remix\mods` in the game folder
   - Check: you now have `rtx-remix\mods\gta4rtx`.
5. **Make three small text files in `rtx-remix\mods`**
   - `gta4rtx_commit.txt` with this text: `c8bad49d384a4f38d48276685cf7f02d2cf34bb4`
   - `gta4rtx_delivery.txt` with this text: `delivery=packaged`
   - `gta4rtx_autopbr_delivery.txt` with this text: `delivery=packaged`
   - What they do: they note which texture version is installed and where it came from.

---

## 4. Graphics settings: `user.conf`

**Copy [`user.conf`](files/gta-4/user.conf) into the game folder.** This is what each line does. "Before" is the value of the mod.

1. **DLSS and frame generation**
   - `rtx.graphicsPreset = 4` - "Custom", so Remix keeps our values
   - `rtx.dlssPreset = 2` - "Custom", so the next line counts
   - `rtx.qualityDLSS = 3` (before: 4, automatic) - DLSS Quality, the sharpest upscaling
     - 2 = Balanced, 1 = Performance. Lower is faster.
   - `rtx.rayreconstruction.preset = 5` - preset E, cleans the noise out of path tracing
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
   - `rtx.di.initialSampleCount = 64` (before: 30) - checks more lamps per pixel, cleaner light at night
   - `rtx.di.enableBestLightSampling = False` (before: True) - switches off one extra step of choosing lamps
   - `rtx.enableTransmissionApproximationInIndirectRays = False` (before: True) - real glass in reflections instead of a shortcut
4. **Bounced light memory** (the mod learns how light spreads in a place)
   - `rtx.neuralRadianceCache.qualityPreset = 2` (before: 1) - one quality level higher
   - `rtx.neuralRadianceCache.trainingMaxPathBounces = 9` (before: 7) - learns from longer light paths
   - `rtx.neuralRadianceCache.targetNumTrainingIterations = 4` (before: 3) - learns a little more per frame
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
   - `rtx.tonemap.psycho17.shadows = 0.96` - fine tuning of dark areas, 1 = neutral
   - `rtx.tonemap.psycho17.purityScale = 1.1` - slightly stronger colours
   - `rtx.tonemap.psycho17.gamutCompressionMode = 1` - keeps very strong colours clean

### Slower cards

These are starting values that we did not test. Change the lines in `user.conf`:

1. **About RTX 4070 or RTX 5070** (not the 5070 Ti)
   - Only on the RTX 4070: `rtx.neuralUplift.enable = False`
   - `rtx.qualityDLSS = 2`
   - `rtx.pathMaxBounces = 3`
   - Delete all 5 lines that start with `rtx.neuralRadianceCache`.
2. **About RTX 4060 or RTX 5060**
   - The same, but `rtx.qualityDLSS = 1`.
   - On both cards: `rtx.neuralUplift.enable = False`
   - Also delete these lines: `rtx.pathMaxBounces`, `rtx.pathMinBounces`, `rtx.di.initialSampleCount`, `rtx.enableTransmissionApproximationInIndirectRays`
3. **RTX 20 and 30**
   - The same as RTX 4060, and also:
   - `rtx.dlfg.enable = False`
   - `rtx.frameGenerationType = 0`
4. **Graphics memory** (`rtx.texturemanager.budgetPercentageOfAvailableVram`)
   - 16 GB or more: `90`
   - 10 to 12 GB: `70`
   - 8 GB: `50`, and delete the line `rtx.upscalingMipBias`

---

## 5. Car camera

1. **Copy [`GTAIV.EFLC.FusionFix.cfg`](files/gta-4/GTAIV.EFLC.FusionFix.cfg) into the folder `plugins`. Choose Replace.**
   - What it does: FusionFix gets exactly the same settings as our game.
2. **These are the car camera lines in it, below `[MISC]`:**
   - `CenteredVehCam = 1` - the camera stays exactly behind the car (0 = a little to the side)
   - `CameraTurnSpeedKBInCar = 7` - with the mouse, it swings back at full speed (0 = slow, 7 = fastest)
   - `CameraTurnSpeedPadInCar = 7` - the same with a controller
   - `DelayBeforeCenteringCameraKBInCar = 0` - with the mouse, it does not wait before it swings back
   - `DelayBeforeCenteringCameraPadInCar = 0` - the same with a controller
3. **These lines come from the mod:**
   - `Windowed = 1` and `BorderlessWindowed = 1` - borderless window
   - `SkipIntro = 1` - skips the intro videos
   - `RawInput = 1` - direct mouse control

You can also change the camera in the game: **Esc > Controls**.

---

## 6. Bluer sky and clearer air

The sunny weather of the mod has too much haze, so the sky looks grey. Open these files in `rtx_comp\weather_presets` with Notepad. Search for the name, then change only the number.

1. **`sunny_windy.conf`**
   - `partlyCloudy_airDensity`
     - Old: `4.3500`
     - New: `1.0000`
     - What it does: normal air. The old value was more than 4 times too thick.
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
     - What it does: normal strength of the light from the sky.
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
     - What it does: slightly cooler, more natural sunlight.

Rain, fog and storm stay as the author made them.

---

## 7. Shinier cars

1. **Copy [`a_dlss5_cars.toml`](files/gta-4/a_dlss5_cars.toml)**
   - Into: `rtx_comp\addon_settings`
2. **It holds one value**
   - `vehicle_dirt_expo = 6.00` (before: 3.00)
     - What it does: a little dirt no longer makes the paint dull. Higher is cleaner.

---

## 8. First start and colours

1. **Start the game.** The first start takes a few minutes.
   - Load a game or start a new one, then close the game.
   - What it does: the mod writes its settings file. Do not create this file yourself, or the game crashes at the start.
2. **Open `rtx_comp\comp_settings.toml` in Notepad**
3. **Change this line**
   - Old: `timecycle_desaturation_enabled = true`
   - New: `timecycle_desaturation_enabled = false`
     - What it does: weather and time of day no longer wash out the colours.
4. **Check this line, but do not change it**
   - `timecycle_colorcorrection_influence = 2.00`
     - What it does: it sets the brightness of the whole picture. `1.00` is about 40% darker, and `0.00` gives a black screen.

---

## 9. Optional: HD textures

1. **Unpack `A_WARCACORTX-1.5.rar`**
   - Copy the folder `A_WARCACORTX` into `rtx-remix\mods`.
2. **Copy the folder `0_dlss5_hd_fixes` from [`files/gta-4`](files/gta-4) into `rtx-remix\mods`**
   - Why: the pack makes some cars look like mirrors. This small fix brings the paint back.
     - `metallic_constant = 0` - the paint is not bare metal
     - `reflection_roughness_constant = 0.045` - smooth and shiny, but not a mirror
   - Keep the name. The `0` at the start makes it win over the pack.

---

## 10. Optional: new Niko

1. **Open the main file (1.1)**
   - Open `Back from Vice City 1.1\GTA IV files`.
   - Copy everything inside into `update\pc\models\cdimages` in the game folder.
     - Check: you now have `playerped.rpf` and `pedprops.img` there.
     - Your original Niko in the folder `pc` is not changed.
2. **Open the "RTX Materials" file (1.1)**
   - Open `Back from Vice City 1.1 RTX`.
   - Copy the folders `0_NikoGTA6` and `0_NikoGTA6Young` into `rtx-remix\mods`.
     - What it does: real skin and hair. Without it he looks plain.

---

# Check that it works

1. **Press Alt+X in the game**
   - This opens all graphics settings.
2. **Look at the tab General**
   - **DLSS Mode:** Quality
   - **Frame generation:** DLSS, 2x
   - **DLSS-NR** (this is DLSS 5): on, Model B
3. **Changed something?** Press **Save Settings**.

**Other keys**

- **F4** - menu of the mod
- **Esc > Controls** - camera

---

# Problems

1. **Stutter or short freezes**
   - Set `rtx.texturemanager.budgetPercentageOfAvailableVram` from `90` to `60`.
2. **Low FPS**
   1. Set `rtx.qualityDLSS` from `3` to `2`.
   2. Set `rtx.pathMaxBounces` from `4` to `2`.
3. **Textures flicker or look too sharp**
   - Set `rtx.upscalingMipBias` to `0`.
4. **The picture is black or very dark**
   - Check that `timecycle_colorcorrection_influence` is `2.00`, then restart the game.
5. **The game does not start**
   - Install Microsoft's [DirectX End-User Runtimes (June 2010)](https://www.microsoft.com/en-us/download/details.aspx?id=8109).
   - Check that the game has no launch options in Steam.

---

# Play without the mod or remove it

1. **Switch it off for a while**
   - Double-click `_toggle-gta4-rtx.bat` in the game folder. Do it again to switch it back on.
2. **Remove only the HD textures**
   - Delete `A_WARCACORTX` and `0_dlss5_hd_fixes` in `rtx-remix\mods`.
3. **Remove only the new Niko**
   - Delete `playerped.rpf` and `pedprops.img` in `update\pc\models\cdimages`.
   - Delete `0_NikoGTA6` and `0_NikoGTA6Young` in `rtx-remix\mods`.
4. **Remove everything**
   - Delete the game folder and put your backup copy back.

---

# All settings in one place

Every file and value of way B on one page. Way A writes the same values. All paths start in the game folder.

1. **From the mod, do not change** ([step 3](#3-copy-the-mods))
   - `commandline.txt`: `-d3dst` `-availablevidmem 4096` `-nomemrestrict` `-forcer2vb` `-noswapdelay` `-noprecache`
     - What it does: start options of the mod, for example more video memory for the game.
   - `update\common\data\visualSettings.dat` comes from FusionFix for RTX. It makes car lights less blinding:
     - `car.taillight.emissive.on` `9.00` (game: 15.00)
     - `car.indicator.emissive.on` `12.00` (game: 18.00)
     - `car.siren.intensity` `18.00` (game: 35.00)
   - `rtx-remix\mods\gta4rtx_commit.txt`, `gta4rtx_delivery.txt`, `gta4rtx_autopbr_delivery.txt` - notes about the texture version
2. **`user.conf`** - 32 lines, copy [the file](files/gta-4/user.conf) as it is ([step 4](#4-graphics-settings-userconf))
   - Slower card? Delete the lines from [Slower cards](#slower-cards).
3. **`plugins\GTAIV.EFLC.FusionFix.cfg`** - copy [the file](files/gta-4/GTAIV.EFLC.FusionFix.cfg) as it is ([step 5](#5-car-camera)). Our changes in it:
   - `CenteredVehCam = 1`
   - `CameraTurnSpeedKBInCar = 7` and `CameraTurnSpeedPadInCar = 7`
   - `DelayBeforeCenteringCameraKBInCar = 0` and `DelayBeforeCenteringCameraPadInCar = 0`
4. **`rtx_comp\weather_presets\`**: `sunny_windy.conf`, `sunny.conf`, `clear.conf` ([step 6](#6-bluer-sky-and-clearer-air))
   - Old and new value of every line are in step 6.
5. **`rtx_comp\addon_settings\a_dlss5_cars.toml`** ([step 7](#7-shinier-cars))
   - `vehicle_dirt_expo = 6.00`
6. **`rtx_comp\comp_settings.toml`**, after the first start ([step 8](#8-first-start-and-colours))
   - `timecycle_desaturation_enabled = false`
   - `timecycle_colorcorrection_influence = 2.00` - only check it
7. **`rtx-remix\mods\0_dlss5_hd_fixes\mod.usda`**, only with the HD textures ([step 9](#9-optional-hd-textures))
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
