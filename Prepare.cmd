@echo off
setlocal EnableExtensions DisableDelayedExpansion
pushd "%~dp0" || exit /b 1
set "createdStage="
set "stage=prepare-%RANDOM%-%RANDOM%"
if exist "Windows-AMD64" goto existing
mkdir "%stage%" || goto failed
set "createdStage=yes"
echo Reassembling the Windows x64 package ...
copy /b parts\package.001+parts\package.002+parts\package.003+parts\package.004+parts\package.005+parts\package.006+parts\package.007+parts\package.008+parts\package.009+parts\package.010+parts\package.011 "%stage%\package.zip" >nul || goto damaged
"%SystemRoot%\System32\certutil.exe" -hashfile "%stage%\package.zip" SHA256 > "%stage%\digest.txt" || goto failed
"%SystemRoot%\System32\findstr.exe" /i /x /c:"928cb9dd325fac7e1e131a7ae308a8091e76ea1ed5815595d96234057f71c2f9" "%stage%\digest.txt" >nul || goto damaged
echo Verified. Extracting Harness and Imece ...
mkdir "%stage%\app" || goto failed
"%SystemRoot%\System32\tar.exe" -xf "%stage%\package.zip" -C "%stage%\app" || goto failed
if not exist "%stage%\app\Harness\Harness.exe" goto failed
if not exist "%stage%\app\Imece\Imece.exe" goto failed
if not exist "%stage%\app\Harness Offline.cmd" goto failed
if not exist "%stage%\app\Imece Offline.cmd" goto failed
if exist "Windows-AMD64" goto failed
move "%stage%\app" "Windows-AMD64" >nul || goto failed
rmdir /s /q "%stage%"
echo Ready. Open Windows-AMD64 and start Harness Offline.cmd or Imece Offline.cmd.
if /i not "%~1"=="--check" start "" "%SystemRoot%\explorer.exe" "%CD%\Windows-AMD64"
popd
exit /b 0

:existing
echo Windows-AMD64 already exists. Extract this download into an empty folder.
goto failed

:damaged
echo Missing or damaged package parts. Extract the complete main.zip again.
:failed
if defined createdStage rmdir /s /q "%stage%"
echo Setup stopped. Check write access, free space and the Windows tools listed in README.md.
if /i not "%~1"=="--check" pause
popd
exit /b 1
