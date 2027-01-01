# Colin McRae Rally (1998) - modern PC patches

**Make Colin McRae Rally (PC, 1998) run properly on a modern Windows PC: widescreen 1920x1080, with one double-click (50 Hz physics is available as an experimental option).**

This tool changes the `Rally.exe` of **your own copy of the game**. It does nothing until you confirm, and it always keeps a backup of your original file.

[Leer en espa&ntilde;ol](README.es.md)

---

## Step 0 - Update the game to version 1.5 (European) first

This tool only works on **Colin McRae Rally updated to the official 1.5 European patch**. Install the game from your own copy, then install that official update from the publisher, *before* using this tool.

You do not have to guess whether it worked: this tool checks your `Rally.exe` and, if it is not the right version, it says so and changes nothing. The American version has a different `Rally.exe` and is not supported.

## What you need

- A Windows PC (Windows 7 or newer). Nothing to install.
- **Your own copy of the game**, installed and updated to **1.5 European** (Step 0).
- **A DirectDraw/Direct3D compatibility wrapper** such as dgVoodoo2. It is not included. On modern PCs this old game usually needs one to display correctly, especially at 1920x1080.
- About five minutes.

## Step by step (no technical knowledge needed)

1. **Download the patcher** from the [latest release](https://github.com/j0rd4nc0d3s/neopatch_colin_mcrae_rally/releases/latest). Under **Assets**, choose `neopatch_colin_mcrae_rally-v1.1.0.zip`.
2. **Extract it.** Right-click the downloaded `.zip` and choose **Extract All...**. (Do not run anything from inside the zip window; it will not work.)
3. **Start the tool.** In the extracted folder, double-click **`neopatches.bat`**.
   - If Windows says *"Windows protected your PC"*: click **More info**, then **Run anyway**. The tool is just text files; you can open `neopatches.bat` and `neopatches.ps1` with Notepad and read exactly what they do.
4. **Pick your game file.** A window opens: choose the `Rally.exe` inside the game's install folder.
   - Easy way to find it: right-click the game's shortcut (desktop or Start menu) and choose **Open file location**. Typical places are `C:\Program Files (x86)\Codemasters\Colin McRae Rally` or `C:\Program Files\Codemasters\Colin McRae Rally`.
5. **Choose a profile** (press Enter for `full`) and confirm with `Y`. The dgVoodoo2 configuration is enabled by default. No-CD, double draw distance and the three options below are independent and off by default.
6. **Done.** Start the game as usual.

> Shortcut: you can also **drag `Rally.exe` and drop it onto `neopatches.bat`**.

If the game is in `C:\Program Files` or `C:\Program Files (x86)` and you get an *access denied* error, right-click `neopatches.bat` and choose **Run as administrator**.

## What's new in 1.1.0

| Installer option | What changes |
|---|---|
| Xbox D-pad navigation (`xbox-menu`) | Navigate menus with the D-pad without the triggers moving the cursor. Requires Xidi and installs `Xidi.ini`. |
| Slightly stronger force feedback (`rumble`) | Raises vibration gain by 3.1% up to the DirectInput maximum. Also affects wheels. |
| Classic speedometer up to 300 (`hud300`) | Extends the rolling speedometer on cars such as the Lancia, RS200 and Audi. It builds marks from 210 to 300 using digits and colours from your own game. |

If you already applied patches, back up your settings and restore the original European 1.5 `Rally.exe` before selecting your profile and options again.

## Profiles

| Profile | What it does | Pick it if... |
|---|---|---|
| `full` (recommended) | Modern Windows fix + 1920x1080 widescreen (original 25 Hz physics) | you want the best experience without changing how the game paces itself |
| `physics` (experimental) | Modern Windows fix + 50 Hz physics (original 4:3 picture) | you want to experiment with smoother driving and accept that **the game may run sped up** |
| `compat` | Only the modern Windows fix | the game does not start and you want the smallest change |

### What each change does

- **Modern Windows fix.** Lets the game start on Windows 7 and newer: it replaces the Windows version check and the direct VGA palette hardware access that modern Windows does not allow.
- **1920x1080 widescreen.** Forces a 1920x1080 video mode, re-lays out the menus and the race display inside a 4:3 area anchored to the screen edges, and widens the field of view so the picture is not stretched.
- **50 Hz physics (experimental, optional).** In single player the game simulates 50 steps per second instead of 25, which feels much smoother. Split screen stays at 25 Hz.
- **Classic speedometer up to 300** (`hud300`, experimental). On cars with a rolling speedometer, the game generates labels from 210 to 300 in steps of ten. It keeps the original units and scale. The digital HUD, tachometer and car speed are unchanged.
- **Longer draw distance (optional, off by default).** Right after each stage is loaded, the game's far plane, its two object-distance values and the five view distances the game picks from when a stage changes its view-distance level (50 to 250 m in the original) are multiplied by 2, so the track and the scenery are drawn farther away. It is not tested on every graphics setup and can make the picture flicker in the distance; if it does, answer no or use a smaller factor (see the comment in `patches/draw-distance.patch`).

## Good to know

- **The 50 Hz physics is experimental and not part of `full`.** With the `physics` profile the game may run **sped up** (everything moves too fast). If you try it: switch **Motion Smoothness off** in the game's options and keep the frame rate capped at **60 FPS** in dgVoodoo2 (`FPSLimit = 60`, already the default in the included configuration). Results vary from PC to PC; if the game runs too fast, go back to `full`.
- **Replays and ghost data saved at 25 Hz** may not play back correctly with the `physics` profile. Back up your saved games.
- Some on-screen elements may not sit perfectly in widescreen (for instance the analog dials of some cars, the countdown, or vertical split screen). Not every element has been checked.
- Resolutions above 2048 pixels wide can fail with this game. If you want 4K, keep the game at 1080p and let your wrapper (for example dgVoodoo2) upscale it.

## My personal setup (reference only)

Besides the patches, this repository includes the **author's personal configuration** for the two tools that were essential to play this game comfortably:

| Files | Tool and version | What it is for |
|---|---|---|
| [`dgvoodoo/dgVoodoo.conf`](dgvoodoo/dgVoodoo.conf) | dgVoodoo2 **2.87.6** | Makes the game display correctly and render up to 4K |
| [`xidi/Xidi.ini`](xidi/Xidi.ini) | Xidi **v5.0.0** | Play with an Xbox controller (Xbox Series X) |

> Results may vary with your hardware and controller. The D-pad mapping has been tested in Colin McRae Rally with an Xbox controller.

dgVoodoo2 and Xidi are **not included**. Download them from their own pages, [dgVoodoo2](https://github.com/dege-diosg/dgVoodoo2) and [Xidi](https://github.com/samuelgr/Xidi); they have their own licenses. Apply this **after** patching the game with the tool above (the `full` profile gives the 1920x1080 picture that dgVoodoo2 then scales up).

**Graphics (dgVoodoo2):** following dgVoodoo2's own instructions for DirectDraw games, copy its 32-bit (x86) `DDraw.dll` and `D3DImm.dll` next to `Rally.exe`, then copy `dgVoodoo.conf` there too (the patcher can do this for you when you answer yes to its dgVoodoo2 question; an existing one is kept as `dgVoodoo.conf.original`). This configuration draws through DirectX 12, full screen, keeping the aspect ratio; it renders at **3840 x 2160** with 8x anti-aliasing and 16x filtering, with vertical sync on, a **60 FPS limit** (`FPSLimit = 60`; the game runs correctly at 60 as long as *Motion Smoothness* is switched off in its options) and dgVoodoo2's watermark off. On a weaker PC, lower `Resolution` (for example `h:1920, v:1080`) and `Antialiasing` (for example `4x`) in the `[DirectX]` section.

**Xbox controller (Xidi)**

Enable **Xbox D-pad navigation** (`xbox-menu`) when patching the game. It installs [`Xidi.ini`](xidi/Xidi.ini) and filters vertical Y-axis commands in menus for all controllers, including wheels. With the INI alone, triggers can still move the cursor.

Keep your existing DLLs if Xidi already works. For a fresh Xidi v5.0.0 setup, copy `winmm.dll`, `dinput.dll` and `Xidi.32.dll` from `Win32` next to `Rally.exe`. The game uses WinMM for axes and buttons and DirectInput for force feedback. Avoid overwriting DLLs from other tools.

- The D-pad sends keyboard arrow keys even during races.
- In the game’s controller options, assign steering to the left stick (X axis), throttle to RT and brake to LT. The triggers share the Y axis in opposite directions. Vertical movement of the left stick is ignored and only the right motor provides force feedback.
The separate `rumble` option raises DirectInput effect gain by 3.1% up to the original maximum. It also affects wheels. Motor mapping and effect duration stay unchanged.

## Undo

The tool saves your original file next to it with `.original` added at the end (`Rally.exe.original`). To go back:

1. Open the game folder in File Explorer and turn on **View -> Show -> File name extensions**.
2. Delete (or rename) the patched `Rally.exe`.
3. Rename `Rally.exe.original` back to `Rally.exe`.
4. If you enabled `xbox-menu`, also restore `Xidi.ini.original` as `Xidi.ini` or remove the INI if you had none.

Advanced: `powershell -File neopatches.ps1 -Restore "C:\path\to\Rally.exe"`.

## Troubleshooting

| What you see | What it means / what to do |
|---|---|
| *"This file is not one of the versions this tool knows"* | Your `Rally.exe` is not the European 1.5 one (other language, not updated yet, or already modified). The message lists the exact versions supported. Do Step 0, then try again. Nothing was changed. |
| *"Access denied"* / *"UnauthorizedAccess"* | Run `neopatches.bat` as administrator (see above). |
| The black window closes immediately | Open `neopatches.bat` from the extracted folder, not from inside the zip. |
| The game does not start after patching | Restore the original (see **Undo**) and try the `compat` profile. Check that your compatibility wrapper (dgVoodoo2 or similar) is installed and working. |
| An antivirus complains about the patched game | A patched `.exe` can look unusual to an antivirus. The tool is plain text you can read; if in doubt, do not use it. |

## What this tool will and will not do

- It **only changes the bytes listed** in the plain-text files in the `patches` folder. Nothing is downloaded and nothing is sent anywhere.
- It **contains no game files**. You need your own copy.
- It **does not remove copy protection or disc checks, unless you ask for it.** The optional **No-CD** question (default: no) makes the game stop asking for its disc, for PCs without a CD drive. It does not install the game's files: they must already be on your hard disk, from your own copy of the game.
- It checks the **SHA-256** of your file first, so it will not patch the wrong version, and verifies the profile result when no optional executable patches are selected.

## Tested on

Developed and tested on one PC:

- Motherboard: ROG STRIX B650-E-I
- CPU: AMD Ryzen 5 9600X
- RAM: 32 GB DDR5, CL30
- GPU: NVIDIA RTX 5070 Ti

It may behave differently on other hardware. Reports are welcome as a GitHub issue; please include your Windows version, graphics card and the profile you used.

## Use at your own risk

This is an unofficial hobby project, not affiliated with the game's developer or publisher. Modifying a program can break it. The tool keeps a backup, but you are responsible for your own files; back up your saved games too. Provided "as is", without warranty of any kind. The MIT license of this repository covers these files only; it grants no rights over the game itself.

<details>
<summary>Technical details</summary>

| | |
|---|---|
| Accepted `Rally.exe` | European 1.5, 1,114,190 bytes, SHA-256 `0eb6ea9652219b9a35c0a6134bf0cdf316dce21215b724cdfc10ba85eb95982a` |
| Also accepted | the same version already carrying a known community Windows-compatibility patch, SHA-256 `c2f1da895e5ef7552db67eb469b73488c8b61e7865bc25d59d83550b244fa042` (whatever that patch did stays as it was) |
| Result of `full` from the first one | SHA-256 `d4966ff651c447cb285147e4b12c041b58bb949b811b18c2dbfb9ecefe554a20` |
| Patch files | `patches/*.patch` (each line: `file offset in hex,new bytes in hex`) |
| Profiles | `profiles/*.txt` |

With the experimental 50 Hz change, the fixed-step timing the game uses with Motion Smoothness on is 20 ms instead of 40 ms. `python3 tools/verify-profiles.py stock=<Rally.exe> modern=<other.exe>` re-checks every profile's result.

</details>
