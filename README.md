# DLSS 5 mod guides

Step-by-step guides in simple words. Every change shows the exact value and what it does. You only need Notepad and File Explorer.

| Game | Guide | What you get |
|---|---|---|
| Amnesia: The Bunker | [Amnesia-dlss-guide-with-mod.md](Amnesia-dlss-guide-with-mod.md) | DLSS 5, DLAA, better contact shadows |
| Silent Hill 2 (2024 remake) | [SilentHil2-dlss-guide-with-mod.md](SilentHil2-dlss-guide-with-mod.md) | DLSS 5, newer DLSS and frame generation, no film grain, realistic horror colours |
| GTA IV: The Complete Edition | [gta-4-dlss-guide-with-mod.md](gta-4-dlss-guide-with-mod.md) | Path tracing, DLSS 5, frame generation, HD textures, new Niko |

## Before you start

1. **Get this repo.** [Download it as a zip](https://github.com/HrithikRaj1999/install-game-mod-dlss5/archive/refs/heads/main.zip) and unpack it. The guides use the small files in the `files` folder.
2. **Graphics card.** Everything was tested on one PC only: RTX 5070 Ti, NVIDIA driver 621.47, Windows 11, 2560x1440. Plan on an RTX 50 card for DLSS 5.
   - Update your driver first: [NVIDIA drivers](https://www.nvidia.com/en-us/drivers/)
3. **Show file endings.** In File Explorer choose **View > Show > File name extensions**. Otherwise you cannot see if a file is called `ReShade.ini` or `ReShade.ini.txt`.
4. **Unpacking.** Windows 11 opens `.zip` and `.rar` files by itself. On Windows 10 use [7-Zip](https://www.7-zip.org/) for `.rar` files.
5. **Back up first.** Each guide tells you what to copy and how to undo everything.

## What is not in this repo

No mod files and no NVIDIA files. Each guide links to the page of the author, because most authors do not allow others to upload their files.

The `files` folder holds only small files made for these guides: settings, one colour filter and one patch tool.

## Is my download the right file?

Some files come from Discord, so check them before you use them. Open PowerShell and type this with your own file path:

```powershell
Get-FileHash "C:\Downloads\nvngx_dlssnr.dll"
```

Compare the result with the list in the guide. A different result means a different version, which we did not test.

## Credits

All mods belong to their authors, who are linked in each guide. These guides are not affiliated with NVIDIA, Frictional Games, Konami, Bloober Team, Rockstar Games or the mod authors.
