CLAVIS FOR WINDOWS  |  Copyright (c) 2026 Yannie D. Forest. All rights reserved.
NO LICENCE IS GRANTED. See `Windows project/LICENCE.txt`.

# Clavis for Windows

The Offline Project's search engine, as a Windows app. Everything in this repository is written by `tools/make_apps.py`
in DevGroup2313/Clavis-Mac (the app's own sources live there); change it there, not here.

**Install**: open the Releases page, download `Clavis-172-Windows-Setup.exe` and run it. It installs for you
alone (no administrator password), puts Clavis in the Start menu, and copies your library aside before every install.
**Uninstall**: Settings, Apps, Clavis, Uninstall. Your library stays in `%LOCALAPPDATA%\Clavis` unless you delete it.
**Without installing**: `Clavis-Windows.zip` holds the same app as one program; unzip it and double-click it.

Every change to `Windows project/` builds it again on GitHub's own Windows machine, which installs it, opens it and
uninstalls it before publishing it (`.github/workflows/clavis-windows.yml`).
