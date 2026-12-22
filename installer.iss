; Squash installer (Inno Setup 6, free from jrsoftware.org)
;
; Put this file in the same folder as squash_app.pyw and squash.ico, then:
;   1. py -m pip install pywebview rarfile pyinstaller
;   2. py -m PyInstaller --noconfirm --noconsole --onedir --name Squash --icon squash.ico --splash splash.png squash_app.pyw
;   3. Open this file in Inno Setup and press Ctrl+F9.
; The installer appears as installer\SquashSetup.exe

[Setup]
AppId={{7C1E5B52-3E0A-4F6B-9C55-2B7D9A4E8F13}
AppName=Squash
AppVersion=1.0.0
AppPublisher=Kelvin Maina
DefaultDirName={autopf}\Squash
DisableProgramGroupPage=yes
; installs for the current user, so no administrator prompt
PrivilegesRequired=lowest
OutputDir=installer
OutputBaseFilename=SquashSetup
SetupIconFile=squash.ico
UninstallDisplayIcon={app}\Squash.exe
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; Flags: unchecked

[Files]
Source: "dist\Squash\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "THIRD-PARTY-NOTICES.txt"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\Squash"; Filename: "{app}\Squash.exe"; AppUserModelID: "Squash.App"
Name: "{autodesktop}\Squash"; Filename: "{app}\Squash.exe"; Tasks: desktopicon; AppUserModelID: "Squash.App"

[Run]
Filename: "{app}\Squash.exe"; Description: "Open Squash"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
; the optional "Send to" entry is created by the app, so remove it here
Type: files; Name: "{userappdata}\Microsoft\Windows\SendTo\Squash.lnk"
