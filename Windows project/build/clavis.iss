; CLAVIS  |  Copyright (c) 2026 Yannie D. Forest. All rights reserved.
; NO LICENCE IS GRANTED. See LICENCE.txt.
;
; The Windows installer, made the way Carpe Diem's and Inkwell's are: built by Inno Setup on GitHub's Windows machine
; from the folder build of Clavis (dist_installed\Clavis). It installs for the current user only, with no
; administrator password, into
;   %LOCALAPPDATA%\Programs\Clavis
; puts Clavis in the Start menu (and on the Desktop if you tick it), and registers an uninstaller in Settings, Apps.
;
; Your library is NOT in that folder. It lives in
;   %LOCALAPPDATA%\Clavis\storage
; so installing, updating and uninstalling never touch it; before each install a COPY of it is made in
;   %LOCALAPPDATA%\Clavis\backups\setup-<date and time>

#ifndef AppVersion
  #define AppVersion "224"
#endif
#ifndef SourceDir
  #define SourceDir "..\dist_installed\Clavis"
#endif
#ifndef OutputDir
  #define OutputDir "..\dist"
#endif

[Setup]
AppId={{48DAD4F6-115D-5C13-9746-08D58C99E5BC}
AppName=Clavis
AppVersion={#AppVersion}
AppVerName=Clavis, build {#AppVersion}
AppPublisher=Yannie D. Forest
AppCopyright=Copyright (c) 2026 Yannie D. Forest. All rights reserved.
DefaultDirName={localappdata}\Programs\Clavis
DefaultGroupName=Clavis
DisableProgramGroupPage=yes
DisableDirPage=yes
PrivilegesRequired=lowest
OutputDir={#OutputDir}
OutputBaseFilename=Clavis-{#AppVersion}-Windows-Setup
SetupIconFile=..\clavis.ico
UninstallDisplayIcon={app}\Clavis.exe
UninstallDisplayName=Clavis
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
RestartApplications=no
ArchitecturesInstallIn64BitMode=x64

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "french"; MessagesFile: "compiler:Languages\French.isl"
; build 224: Clavis's eight languages; Inno Setup has no Haitian Creole of its own, so Kreyol.isl stands beside this file
Name: "kreyol"; MessagesFile: "compiler:Default.isl,Kreyol.isl"
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"
Name: "portuguese"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"
Name: "italian"; MessagesFile: "compiler:Languages\Italian.isl"
Name: "dutch"; MessagesFile: "compiler:Languages\Dutch.isl"
Name: "german"; MessagesFile: "compiler:Languages\German.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{userprograms}\Clavis"; Filename: "{app}\Clavis.exe"; WorkingDir: "{app}"; Comment: "Clavis, build {#AppVersion}"
Name: "{userdesktop}\Clavis"; Filename: "{app}\Clavis.exe"; WorkingDir: "{app}"; Comment: "Clavis, build {#AppVersion}"; Tasks: desktopicon

[Registry]
; build 164: Windows lists Clavis among its web browsers (Settings, Default apps); the app writes the same at every start
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Clavis"; ValueType: string; ValueName: ""; ValueData: "Clavis"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Clavis\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: """{app}\Clavis.exe"",0"
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Clavis\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\Clavis.exe"""
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Clavis\Capabilities"; ValueType: string; ValueName: "ApplicationName"; ValueData: "Clavis"
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Clavis\Capabilities"; ValueType: string; ValueName: "ApplicationDescription"; ValueData: "Clavis: search, browse and keep, on this computer"
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Clavis\Capabilities"; ValueType: string; ValueName: "ApplicationIcon"; ValueData: """{app}\Clavis.exe"",0"
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Clavis\Capabilities\URLAssociations"; ValueType: string; ValueName: "http"; ValueData: "ClavisURL"
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Clavis\Capabilities\URLAssociations"; ValueType: string; ValueName: "https"; ValueData: "ClavisURL"
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Clavis\Capabilities\StartMenu"; ValueType: string; ValueName: "StartMenuInternet"; ValueData: "Clavis"
Root: HKCU; Subkey: "Software\RegisteredApplications"; ValueType: string; ValueName: "Clavis"; ValueData: "Software\Clients\StartMenuInternet\Clavis\Capabilities"; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\ClavisURL"; ValueType: string; ValueName: ""; ValueData: "Clavis link"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\ClavisURL"; ValueType: string; ValueName: "URL Protocol"; ValueData: ""
Root: HKCU; Subkey: "Software\Classes\ClavisURL\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: """{app}\Clavis.exe"",0"
Root: HKCU; Subkey: "Software\Classes\ClavisURL\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\Clavis.exe"" ""%1"""

[Run]
Filename: "{app}\Clavis.exe"; Description: "{cm:LaunchProgram,Clavis}"; Flags: nowait postinstall skipifsilent

[UninstallRun]
Filename: "{sys}\taskkill.exe"; Parameters: "/F /IM ""Clavis.exe"" /T"; Flags: runhidden; RunOnceId: "StopClavis"

[UninstallDelete]
Type: files; Name: "{app}\clavis_crash.log"

[Code]
{ Before anything changes: close a running Clavis, and copy the folder that holds your library to backups. A copy
  only; nothing is moved or deleted. }
procedure CurStepChanged(CurStep: TSetupStep);
var
  Code: Integer;
  Src, Dst: String;
begin
  if CurStep = ssInstall then
  begin
    Exec(ExpandConstant('{sys}\taskkill.exe'), '/F /IM "Clavis.exe" /T', '', SW_HIDE, ewWaitUntilTerminated, Code);
    Src := ExpandConstant('{localappdata}\Clavis\storage');
    if DirExists(Src) then
    begin
      Dst := ExpandConstant('{localappdata}\Clavis\backups\setup-') + GetDateTimeString('yyyymmdd-hhnnss', #0, #0) + '\storage';
      Exec(ExpandConstant('{sys}\robocopy.exe'), '"' + Src + '" "' + Dst + '" /E /R:1 /W:1 /NFL /NDL /NJH /NJS /XD Cache "Code Cache" GPUCache DawnCache GrShaderCache ShaderCache',
           '', SW_HIDE, ewWaitUntilTerminated, Code);
    end;
  end;
end;
