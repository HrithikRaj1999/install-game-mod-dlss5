# DLSS 5 mod guides

Easy step-by-step guides. Each change shows the exact value and what it does.

You only need **File Explorer** and **Notepad**.

| Game | Guide | What you get |
|---|---|---|
| Amnesia: The Bunker | [Amnesia-dlss-guide-with-mod.md](Amnesia-dlss-guide-with-mod.md) | DLSS 5, DLAA, better contact shadows |
| Silent Hill 2 (2024 remake) | [SilentHil2-dlss-guide-with-mod.md](SilentHil2-dlss-guide-with-mod.md) | DLSS 5, newer DLSS and frame generation, no film grain, realistic horror colours |
| GTA IV: The Complete Edition | [gta-4-dlss-guide-with-mod.md](gta-4-dlss-guide-with-mod.md) | Path tracing, DLSS 5, frame generation, HD textures, new Niko |

## Before you start

1. **Get the files of this page.**
   - [Download them as a zip](https://github.com/HrithikRaj1999/install-game-mod-dlss5/archive/refs/heads/main.zip).
   - Right-click the zip and choose **Extract All**.
   - 💡 Why: the guides use the small files in the `files` folder.
2. **Check your graphics card.**
   - We tested on one PC: RTX 5070 Ti, NVIDIA driver 621.47, Windows 11, 2560x1440.
   - For DLSS 5, plan on an RTX 50 card.
   - Update your driver first: [NVIDIA drivers](https://www.nvidia.com/en-us/drivers/)
3. **Show file endings.**
   - In File Explorer, click **View > Show > File name extensions**.
   - 💡 Why: now you can see if a file is `ReShade.ini` or `ReShade.ini.txt`.
4. **Unpacking files.**
   - Windows 11 opens `.zip` and `.rar` files by itself.
   - On Windows 10, use [7-Zip](https://www.7-zip.org/) for `.rar` files.
5. **Back up first.**
   - Each guide tells you what to copy and how to undo everything.

## What is not on this page

- No mod files and no NVIDIA files.
- Each guide links to the page of the author.
- 💡 Why: most authors do not allow others to upload their files.
- The `files` folder only has small files made for these guides: settings, one colour filter and one patch tool.

## Is my download the right file?

Some files come from Discord. Check them before you use them.

1. Open **PowerShell**.
2. Type this, with your own file path:

```powershell
Get-FileHash "C:\Downloads\nvngx_dlssnr.dll"
```

3. Compare the result with the list at the end of the guide.
   - ⚠️ Careful: a different result means a different version. We did not test that one.

## Credits

All mods belong to their authors. Each guide links to them.

These guides are not affiliated with NVIDIA, Frictional Games, Konami, Bloober Team, Rockstar Games or the mod authors.
