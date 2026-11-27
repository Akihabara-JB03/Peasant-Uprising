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
[Files]
  Source: "..\..\data\*"; DestDir: "{app}\data"; Flags: recursesubdirs createallsubdirs
  Source: "..\..\assets\*"; DestDir: "{app}\assets"; Flags: recursesubdirs createallsubdirs
  Source: "..\..\bin\*"; DestDir: "{app}\bin"; Flags: recursesubdirs createallsubdirs
  Source: "..\..\sourceurl.txt"; DestDir: "{app}"
  Source: "..\..\LICENSE"; DestDir: "{app}"
  Source: "..\..\README.MD"; DestDir: "{app}"