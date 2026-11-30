# DOTFILES

### Visual Studio Setup
 > [!WARNING]
 >Untested on Visual Studio versions older than 18.12.1
 - Copy the files into %localappdata%\Microsoft\VisualStudio\\{"CurrentVersion"}
 ---
### Scripts
- Windows
  - Add SCRIPTS_ROOT to Environment variables pointing at the folder with scripts
  - Copy startup.bat into %appdata%\Microsoft\Windows\Start Menu\Programs\Startup
> [!IMPORTANT]
> Repair the paths in the scripts, some might be hardcoded and the behaviour is undefined!
