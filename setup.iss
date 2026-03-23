[Setup]
AppName=MauiApp3
AppVersion=1.0
DefaultDirName={pf}\MauiApp3
DefaultGroupName=MauiApp3
OutputDir=.
OutputBaseFilename=setup
Compression=lzma
SolidCompression=yes

[Files]
Source: "C:\Users\startbit\source\repos\MauiApp3\MauiApp3\bin\Release\net8.0-windows10.0.19041.0\win-x64\publish\*"; DestDir: "{app}"; Flags: recursesubdirs

[Icons]
Name: "{group}\MauiApp3"; Filename: "{app}\MauiApp3.exe"
Name: "{commondesktop}\MauiApp3"; Filename: "{app}\MauiApp3.exe"

[Run]
; Install Windows App Runtime (VERY IMPORTANT)
Filename: "https://aka.ms/windowsappsdk/1.4/latest/windowsappruntimeinstall-x64.exe"; Flags: shellexec waituntilterminated

; Run your app after install
Filename: "{app}\MauiApp3.exe"; Description: "Launch App"; Flags: nowait postinstall

