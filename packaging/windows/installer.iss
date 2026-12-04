; OpusSkate Windows installer — compile with Inno Setup 6:
;   ISCC.exe /DStagingDir=<dir with opus-skate.exe + SDL2.dll> installer.iss
; (CI does this automatically on tag pushes, see .github/workflows/release.yml)

#define MyAppName "OpusSkate"
#define MyAppExeName "opus-skate.exe"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "AsgerJon"
#define MyAppURL "https://github.com/AsgerJon/OpusSkate"

#ifndef StagingDir
  #define StagingDir SourcePath + "..\..\dist\windows"
#endif

[Setup]
AppId={{8F3C1A2E-7B4D-4E5A-9C6F-2D1B0A3E5C77}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName={autopf}\OpusSkate
DefaultGroupName=OpusSkate
DisableProgramGroupPage=yes
LicenseFile={#SourcePath}..\..\LICENSE
OutputDir={#SourcePath}..\..\dist
OutputBaseFilename=OpusSkate-Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "{#StagingDir}\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#StagingDir}\SDL2.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#StagingDir}\README.txt"; DestDir: "{app}"; Flags: ignoreversion isreadme

[Icons]
Name: "{group}\OpusSkate"; Filename: "{app}\{#MyAppExeName}"
Name: "{group}\{cm:UninstallProgram,OpusSkate}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\OpusSkate"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Launch OpusSkate now"; Flags: nowait postinstall skipifsilent
