; installer.iss
#define MyAppName "DarkChat"
#define MyAppVersion "0.1.0"
#define MyAppPublisher "CarMezz"
#define MyAppExeName "DarkChat.exe"

[Setup]
; Уникальный ID приложения (не меняй его при обновлениях версий)
AppId={{D3A9F1B2-8E4C-4A1D-9F2B-7C5E3A6D8B4F}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
; Установка в папку пользователя (не требует прав администратора)
DefaultDirName={autopf}\{#MyAppName}
DisableProgramGroupPage=yes
; Файл лицензии
LicenseFile=LICENSE
; Куда сохранять готовый установщик
OutputDir=dist
OutputBaseFilename=DarkChat-Setup-{#MyAppVersion}
SetupIconFile=assets\darkchat.ico
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
; Разрешаем установку без прав админа
PrivilegesRequired=lowest

[Languages]
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
; Берем наш собранный exe и кладем его в папку установки
Source: "dist\DarkChat.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
; Создаем ярлыки в меню Пуск и на Рабочем столе
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
; Предложить запустить программу после установки
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent
