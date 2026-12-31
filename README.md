CLAVIS FOR WINDOWS  |  Copyright (c) 2026 Yannie D. Forest. All rights reserved.
NO LICENCE IS GRANTED. See `Windows project/LICENCE.txt`.

# Clavis for Windows

<!-- download:begin -->
## Download Clavis

Each device's newest build is on its repository's Releases page, named "Clavis <build> for <device> (<day>)" and marked the latest. The links below always give that newest build. Every file of this device's newest build is on [the Releases page](https://github.com/DevGroup2313/Clavis-Window/releases/latest).

| Your device | Download | How to install |
| --- | --- | --- |
| **Mac** | [Clavis-Mac.zip](https://github.com/DevGroup2313/Clavis-Mac/releases/download/clavis-mac/Clavis-Mac.zip) | Unzip it and drag the app to Applications. The first time, right-click it and choose Open (on macOS 15 and later: System Settings, Privacy and Security, Open Anyway). |
| **Windows** | [Clavis-Windows-Setup.exe](https://github.com/DevGroup2313/Clavis-Window/releases/download/clavis-windows/Clavis-Windows-Setup.exe) (the installer), or [Clavis-Windows.zip](https://github.com/DevGroup2313/Clavis-Window/releases/download/clavis-windows/Clavis-Windows.zip) (one program, no install) | Double-click it. If SmartScreen warns, choose More info, then Run anyway. It needs no administrator password. |
| **iPhone and iPad** | [Clavis.ipa](https://github.com/DevGroup2313/Clavis-IOS-Android/releases/download/clavis-ios/Clavis.ipa) | On a computer (Windows or Mac), open Sideloadly, connect the iPhone or iPad with its cable, drag the file into Sideloadly, type your Apple ID and press Start. With a free Apple ID it must be installed again this way every 7 days; your work stays. |
| **Fire tablet and Android** | [clavis.apk](https://github.com/DevGroup2313/Clavis-IOS-Android/releases/download/clavis-apk/clavis.apk) | Open it on the tablet and tap Install (allow apps from unknown sources once). A new build installs over the old one and keeps your work. |

<!-- download:end -->

The Offline Project's search engine, as a Windows app. Everything in this repository is written by `tools/make_apps.py`
in DevGroup2313/Clavis-Mac (the app's own sources live there); change it there, not here.

**Install**: download [`Clavis-Windows-Setup.exe`](https://github.com/DevGroup2313/Clavis-Window/releases/download/clavis-windows/Clavis-Windows-Setup.exe),
the newest installer (the same file as `Clavis-222-Windows-Setup.exe` on the Releases page), and run it. It installs for you
alone (no administrator password), puts Clavis in the Start menu, and copies your library aside before every install.
**Uninstall**: Settings, Apps, Clavis, Uninstall. Your library stays in `%LOCALAPPDATA%\Clavis` unless you delete it.
**Without installing**: `Clavis-Windows.zip` holds the same app as one program; unzip it and double-click it.

Every change to `Windows project/` builds it again on GitHub's own Windows machine, which installs it, opens it and
uninstalls it before publishing it (`.github/workflows/clavis-windows.yml`).
