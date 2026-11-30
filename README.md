# DOTFILES

### Zed 
- Windows
  - Copy the files in %appdata%\Zed\

### Visual Studio
 > [!WARNING]
 >Untested on Visual Studio versions older than 18.12.1
 - Import vs_exported.vssettings in Visual Studio using Tools -> Import and Export Settings
 - Import resharper_exported.DotSettings using Resharper Configuration -> Manage... -> This Computer -> Import and Export -> Export from File...
 - Copy settings.json and ColorThemes files into %localappdata%\Microsoft\VisualStudio\\{"CurrentVersion"}
 ---
### Scripts
- Windows
  - Add SCRIPTS_ROOT to Environment variables pointing at the folder with scripts
  - Copy startup.bat into %appdata%\Microsoft\Windows\Start Menu\Programs\Startup
> [!IMPORTANT]
> Repair the paths in the scripts, some might be hardcoded and the behaviour is undefined!
