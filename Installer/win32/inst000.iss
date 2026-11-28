[Setup]
  AppName="Peasant Uprising"
  AppVersion=0.1.0
  AppPublisherURL=https://github.com/Akihabara-JB03/Peasant-Uprising
  DefaultDirName={localappdata}\Programs\PeasantUprising
  AppPublisher="Akihabara-JB03"
  SetupIconFile=..\..\assets\ICON\app.ico
  OutputBaseFilename=PEASANTUPRISINGSET0.1.0
  LicenseFile=..\..\LICENSE
  InfoBeforeFile=..\..\README.txt
  UninstallDisplayIcon={app}\assets\ICON\app.ico
  UninstallDisplayName=Peasant Uprising
[Files]
  Source: "..\..\data\*"; DestDir: "{app}\data"; Flags: recursesubdirs createallsubdirs
  Source: "..\..\assets\*"; DestDir: "{app}\assets"; Flags: recursesubdirs createallsubdirs
  Source: "..\..\bin\*"; DestDir: "{app}\bin"; Flags: recursesubdirs createallsubdirs
  Source: "..\..\sourceurl.txt"; DestDir: "{app}"
  Source: "..\..\LICENSE"; DestDir: "{app}"
  Source: "..\..\README.MD"; DestDir: "{app}"
 [UninstallDelete]
  Type: filesandordirs; Name: "{app}\bin"
  Type: filesandordirs; Name: "{app}\data"
  Type: filesandordirs; Name: "{app}\assets"
 [Icons]
  Name:{group}\peasantuprising; Filename: {app}\bin\net10.0\peasantuprising.exe; WorkingDir:{app}\bin\net10.0\; IconFilename:{app}\assets\ICON\app.ico;
  Name:{group}\uninstall peasantuprising; Filename: {uninstallexe}