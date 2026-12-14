@echo off
setlocal EnableExtensions
chcp 65001 >nul
title ZEL DENEME KOLEKSIYONU KURULUMU

set "ROOT=%USERPROFILE%\Desktop\ZEL DENEME KOLEKSIYONU"
set "SRC=%ROOT%\SAHNELER"
set "PY=%ROOT%\.venv\Scripts\python.exe"

echo.
echo ZEL DENEME KOLEKSIYONU
echo ======================
echo Masaustune 9 sahne kurulacak.
echo.

where py >nul 2>nul
if errorlevel 1 (
    echo Python Launcher bulunamadi. Python 3.11 x64 kurup tekrar deneyin.
    pause
    exit /b 1
)

if not exist "%ROOT%" mkdir "%ROOT%"
if not exist "%SRC%" mkdir "%SRC%"

echo [1/4] Python 3.11 sanal ortami...
if not exist "%PY%" py -3.11 -m venv "%ROOT%\.venv"
if not exist "%PY%" (
    echo Python 3.11 bulunamadi. Python 3.11 x64 kurulu olmali.
    pause
    exit /b 1
)

echo [2/4] Sahne kaynaklari indiriliyor...
for %%N in (1 2 3 4 5 6 7 8 9) do (
    echo   Sahne %%N
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -UseBasicParsing 'https://raw.githubusercontent.com/fkuysal4545-cell/-zel-deneme/main/%%N' -OutFile '%SRC%\%%N.py'"
    if errorlevel 1 (
        echo Sahne %%N indirilemedi.
        pause
        exit /b 1
    )
)

echo [3/4] Kutuphaneler kuruluyor...
"%PY%" -m pip install --upgrade pip
if errorlevel 1 goto :error
"%PY%" -m pip install numpy pillow pygame opencv-python imageio-ffmpeg winrt-runtime winrt-Windows.Media.Control
if errorlevel 1 goto :error

echo [4/4] Dokuz ayri baslatici hazirlaniyor...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
 "$root=$env:USERPROFILE+'\Desktop\ZEL DENEME KOLEKSIYONU';" ^
 "$labels=@('01 - KAR ASCII SAHNESI','02 - YILBASI KAR SAHNESI','03 - CRIMSON EYE 3D','04 - CHRISTMAS CAT','05 - ASCII HEART','06 - PLUSH KITTEN','07 - OCEAN DRIVE','08 - OCEAN DRIVE ALT','09 - TWO OF US');" ^
 "$template=@('@echo off','setlocal','chcp 65001 >nul','cd /d ""%~dp0SAHNELER""','set ""PATH=%~dp0.venv\Scripts;%PATH%""','for /f ""delims="" %%F in (''""%~dp0.venv\Scripts\python.exe"" -c ""import imageio_ffmpeg,os;print(os.path.dirname(imageio_ffmpeg.get_ffmpeg_exe()))""'') do set ""PATH=%%F;%PATH%""','""%~dp0.venv\Scripts\python.exe"" ""%~dp0SAHNELER\{N}.py""','if errorlevel 1 pause');" ^
 "for($i=1;$i -le 9;$i++){ $body=($template -replace '\{N\}',$i) -join [Environment]::NewLine; [IO.File]::WriteAllText(($root+'\'+$labels[$i-1]+'.bat'),$body+[Environment]::NewLine,[Text.Encoding]::ASCII) }"
if errorlevel 1 goto :error

(
echo ZEL DENEME KOLEKSIYONU
echo.
echo 1-4: Canli pencere acan sahneler.
echo 5-9: MP4 video render eden sahneler.
echo Video ciktilari SAHNELER klasorune yazilir.
echo.
echo SAHNE 2 icin kar.jpg dosyasini SAHNELER klasorune koy.
echo Bu dosya olmadan SAHNE 2 acilmaz.
echo.
echo Her sahneyi kendi BAT dosyasindan baslat.
) > "%ROOT%\BASLANGIC.txt"

echo.
echo Kurulum tamamlandi: "%ROOT%"
start "" "%ROOT%"
pause
exit /b 0

:error
echo.
echo Kurulumda hata olustu. Hata satirlarini kontrol et.
pause
exit /b 1
