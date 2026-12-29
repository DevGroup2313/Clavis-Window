CLAVIS  |  Copyright (c) 2026 Yannie D. Forest. All rights reserved. NO LICENCE IS GRANTED. See LICENCE.txt.

# Clavis for Windows

**Install.** Download Clavis-Windows-Setup.exe (the newest installer) from the Releases page ("clavis-windows") and run it.
It installs for you alone, with no administrator password, adds Clavis to the Start menu (and to the Desktop if you
tick it). If Windows SmartScreen says it protected your PC: More info, Run anyway (it is not signed by Microsoft).

**Uninstall.** Settings, Apps, Clavis, Uninstall. Your library stays in %LOCALAPPDATA%\Clavis until you delete
that folder too; a copy of it is made before every install, in %LOCALAPPDATA%\Clavis\backups.

**Installer en français.** Téléchargez Clavis-Windows-Setup.exe et lancez-le : l'installation se
fait pour vous seul, sans mot de passe administrateur. Pour désinstaller : Paramètres, Applications, Clavis, Désinstaller.

**The single program.** Clavis-Windows.zip holds Clavis.exe, which opens from anywhere you put it.

**How it is made.** clavis_app.py opens clavis.html (the whole app) in a native window (Edge WebView2), served from this
PC only at 127.0.0.1:42071. GitHub builds it (.github/workflows/clavis-windows.yml), installs it, opens it,
uninstalls it, checks the library folder was untouched, and publishes it.
