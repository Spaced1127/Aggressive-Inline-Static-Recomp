@echo off
setlocal
call "C:\Program Files (x86)\Microsoft Visual Studio\18\BuildTools\Common7\Tools\VsDevCmd.bat" -arch=amd64 -host_arch=amd64 >nul
rem The shared ModernGekko build tree is configured for another port, so the
rem Aggressive Inline runner needs its own branding values on every configure:
rem runner name, window title, user-directory name and no fixed disc ID.
rem
rem Locked settings are compiled into gile.exe and applied above every INI
rem layer for GILE51 only (docs/notes/14-movielot-stutter.md):
rem   Core.StaticRecompIdlePC=0x80143348  SDK SelectThread idle loop
rem   Core.FastDiscSpeed=True             no emulated seek/rotation latency
rem Requires docs/patches/moderngekko-locked-settings.patch in the shared tree.
"C:\Program Files\CMake\bin\cmake.exe" "H:\Projects\SB-RFD\build\moderngekko" -DMODERNGEKKO_RUNNER_OUTPUT_NAME=gile -DMODERNGEKKO_DEFAULT_WINDOW_TITLE="Aggressive Inline" -DMODERNGEKKO_USER_DIRECTORY_NAME=moderngekko "-DMODERNGEKKO_REQUIRED_DISC_ID:STRING=" "-DMODERNGEKKO_REQUIRED_DOL_SHA256:STRING=" "-DMODERNGEKKO_LOCKED_SETTINGS:STRING=Core.StaticRecompIdlePC=0x80143348,Core.FastDiscSpeed=True" "-DMODERNGEKKO_LOCKED_SETTINGS_DISC_ID:STRING=GILE51"
if errorlevel 1 exit /b %ERRORLEVEL%
cmake --build "H:\Projects\SB-RFD\build\moderngekko" --target moderngekko-run -j16
if errorlevel 1 exit /b %ERRORLEVEL%
copy /Y "H:\Projects\SB-RFD\build\moderngekko\gile.exe" "%~dp0..\build\gile.exe" >nul
exit /b %ERRORLEVEL%
