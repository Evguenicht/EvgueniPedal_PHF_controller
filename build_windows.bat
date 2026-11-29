@echo off
setlocal
cd /d "%~dp0"

echo ==========================================
echo EvgueniPedal PHF - Windows executable build
echo ==========================================

where py >nul 2>nul
if errorlevel 1 (
    echo Python launcher "py" not found. Install Python 3.14 64-bit.
    pause
    exit /b 1
)

py -3.14 -m pip install --upgrade pip
if errorlevel 1 goto :error
py -3.14 -m pip install -r requirements.txt pyinstaller
if errorlevel 1 goto :error

REM Build the controller as a standalone console executable.
py -3.14 -m PyInstaller --noconfirm --clean --onefile --console ^
  --name PHF_Controller ^
  --paths modules ^
  --collect-all serial ^
  --collect-all pyirsdk ^
  --distpath build\controller_dist ^
  --workpath build\controller_work ^
  modules\PHF_controller.py
if errorlevel 1 goto :error

REM Build French launcher.
py -3.14 -m PyInstaller --noconfirm --clean --onedir --windowed ^
  --name EvgueniPedal_FR ^
  --paths modules ^
  --distpath build\fr_dist ^
  --workpath build\fr_work ^
  Lanceur_EvgueniPedal.pyw
if errorlevel 1 goto :error

REM Build English launcher.
py -3.14 -m PyInstaller --noconfirm --clean --onedir --windowed ^
  --name EvgueniPedal_EN ^
  --paths modules ^
  --distpath build\en_dist ^
  --workpath build\en_work ^
  Launcher_EvgueniPedal.pyw
if errorlevel 1 goto :error

REM Keep the editable settings file and the game modules beside each launcher.
for %%D in (build\fr_dist\EvgueniPedal_FR build\en_dist\EvgueniPedal_EN) do (
    copy /Y EPPHF_settings.json "%%D\EPPHF_settings.json" >nul
    xcopy /E /I /Y modules "%%D\modules" >nul
    mkdir "%%D\PHF_Controller" 2>nul
    copy /Y build\controller_dist\PHF_Controller.exe "%%D\PHF_Controller\PHF_Controller.exe" >nul
    copy /Y README_FR.txt "%%D\README_FR.txt" >nul
    copy /Y README_EN.txt "%%D\README_EN.txt" >nul
    copy /Y LICENSE "%%D\LICENSE" >nul
)

echo.
echo Build completed.
echo French application: build\fr_dist\EvgueniPedal_FR
echo English application: build\en_dist\EvgueniPedal_EN
echo Distribute each complete folder, or ZIP it before uploading to GitHub.
echo.
pause
exit /b 0

:error
echo.
echo BUILD FAILED. Read the error messages above.
pause
exit /b 1
