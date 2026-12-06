; Inno Setup script. Packs dist\ (windeployqt output) into dist_setup\.
; Build: ISCC /DAppVersion=1.2.3 packaging\installer.iss  (run from the repository root)

#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif

[Setup]
AppId={{C3E5A1D2-6B84-4F0A-9D17-5A2E8B7C4F31}
AppName=Registerer
AppVersion={#AppVersion}
AppPublisher=Mike Bergmann
DefaultDirName={autopf}\Registerer
DefaultGroupName=Registerer
UninstallDisplayIcon={app}\Registerer.exe
LicenseFile=..\LICENSE.txt
SetupIconFile=icon.ico
OutputDir=..\dist_setup
OutputBaseFilename=Registerer-{#AppVersion}-setup
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
; Per-user install by default; the user can choose "all users" in the setup dialog.
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
WizardStyle=modern

[Files]
Source: "..\dist\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{group}\Registerer"; Filename: "{app}\Registerer.exe"
Name: "{autodesktop}\Registerer"; Filename: "{app}\Registerer.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a &desktop shortcut"; Flags: unchecked

[Run]
Filename: "{app}\Registerer.exe"; Description: "Launch Registerer"; Flags: nowait postinstall skipifsilent
