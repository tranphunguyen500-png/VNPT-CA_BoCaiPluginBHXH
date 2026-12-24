@echo off
setlocal EnableExtensions EnableDelayedExpansion

:: ---------------------------------------------------------
:: Kiem tra va tu dong nang quyen Administrator
:: ---------------------------------------------------------
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [INFO] Dang yeu cau quyen Administrator...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

cd /d "%~dp0"
set "TEMP_DIR=%TEMP%\VNPT_CA_Plugin_Setup"
set "ZIP_FILE="
set "EXE_FILE="
set "TOKEN_SETUP="

echo =========================================================
echo   CAI DAT NHANH VNPT-CA PLUGIN ^& USB TOKEN (VNPT-BHXH)
echo =========================================================
echo.

:: Canh bao neu dang chay truc tiep trong file .zip chua giai nen
echo "%~dp0" | findstr /i "\\Temp\\" >nul
if %errorlevel% equ 0 (
    echo [CANH BAO] Co ve ban dang chay file .bat truc tiep tu ben trong file .zip!
    echo Hay giai nen TOAN BO thu muc VNPT-CA_BoCaiPlugin ra ngoai truoc khi chay.
    echo.
)

:: ---------------------------------------------------------
:: Buoc 1: Kiem tra VNPT-CA Plugin da cai san trong may
:: ---------------------------------------------------------
echo [1/5] Dang kiem tra phien ban VNPT-CA Plugin da cai san...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$paths = @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*', 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*', 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*');" ^
  "$apps = Get-ItemProperty $paths -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -match 'VNPT.*Plugin|Plugin.*VNPT|VNPT-CA' };" ^
  "if ($apps) { foreach ($a in $apps) { Write-Host ('      [DA CAI] ' + $a.DisplayName + '  (v' + $a.DisplayVersion + ')') } } else { Write-Host '      [CHUA CO] Chua thay VNPT-CA Plugin trong he thong.' }"
echo.

set "DO_PLUGIN="
set /p "DO_PLUGIN=Ban co muon cai dat / cai lai VNPT-CA Plugin? (Y/N): "
if /i "%DO_PLUGIN%"=="Y" (
    for %%F in ("%~dp0VNPT-CA Plugin_Setup*.zip") do (
        if not defined ZIP_FILE set "ZIP_FILE=%%~fF"
    )
    if not defined ZIP_FILE (
        for %%F in ("%~dp0*.zip") do (
            if not defined ZIP_FILE set "ZIP_FILE=%%~fF"
        )
    )

    if not defined ZIP_FILE (
        echo [CANH BAO] Khong tim thay file .zip bo cai VNPT-CA Plugin trong:
        echo   "%~dp0"
        echo Hay dat file VNPT-CA Plugin_Setup_...zip chung thu muc voi file .bat nay.
    ) else (
        echo       Tim thay bo cai: "!ZIP_FILE!"
        echo       Dang go canh bao bao mat Internet (Unblock-File)...
        powershell -NoProfile -ExecutionPolicy Bypass -Command "Unblock-File -LiteralPath '!ZIP_FILE!' -ErrorAction SilentlyContinue"

        if exist "%TEMP_DIR%" rmdir /s /q "%TEMP_DIR%"
        mkdir "%TEMP_DIR%"

        echo       Dang giai nen vao thu muc tam "%TEMP_DIR%"...
        powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -LiteralPath '!ZIP_FILE!' -DestinationPath '%TEMP_DIR%' -Force"
        if !errorlevel! neq 0 (
            echo [LOI] Giai nen that bai! Vui long kiem tra lai file .zip.
        ) else (
            powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ChildItem -LiteralPath '%TEMP_DIR%' -Recurse -File | Unblock-File -ErrorAction SilentlyContinue"
            for /r "%TEMP_DIR%" %%E in (*.exe) do (
                if not defined EXE_FILE set "EXE_FILE=%%~fE"
            )
            if not defined EXE_FILE (
                echo [LOI] Khong tim thay file .exe ben trong bo cai da giai nen.
            ) else (
                echo       Dang mo trinh cai dat: "!EXE_FILE!"
                echo       (Bam Next / Install -^> Finish trong cua so cai dat)
                start /wait "" "!EXE_FILE!"
                echo       Da dong trinh cai dat Plugin.
            )
        )
    )
) else (
    echo       Da bo qua buoc cai VNPT-CA Plugin.
)
echo.

:: ---------------------------------------------------------
:: Buoc 2: Tu do o dia ao USB Token VNPT-CA Ace
:: ---------------------------------------------------------
echo [2/5] Dang tim o dia USB Token VNPT-CA Ace (setupTokenV8.exe)...
for %%D in (D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    if exist "%%D:\setupTokenV8.exe" (
        if not defined TOKEN_SETUP set "TOKEN_SETUP=%%D:\setupTokenV8.exe"
    )
)

if defined TOKEN_SETUP (
    echo       Tim thay: "%TOKEN_SETUP%"
    set "DO_TOKEN="
    set /p "DO_TOKEN=Ban co muon cai/sua driver USB Token (setupTokenV8.exe)? (Y/N): "
    if /i "!DO_TOKEN!"=="Y" (
        echo       Dang mo "%TOKEN_SETUP%"...
        start /wait "" "%TOKEN_SETUP%"
        echo       Da dong trinh cai dat USB Token.
    ) else (
        echo       Da bo qua buoc cai USB Token.
    )
) else (
    echo       [CHUA THAY] Khong tim thay setupTokenV8.exe tren cac o D:..Z:.
    echo       Neu chua cai driver USB Token, hay cam USB Token vao cong USB khac roi thu lai.
)
echo.

:: ---------------------------------------------------------
:: Buoc 3: Kiem tra hau cai dat (DAT / CHUA DAT)
:: ---------------------------------------------------------
echo [3/5] Kiem tra trang thai sau khi cai dat:
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$svc = Get-Service -ErrorAction SilentlyContinue | Where-Object { ($_.Name -match 'VNPT|Plugin' -or $_.DisplayName -match 'VNPT.*Plugin|Plugin.*VNPT') -and $_.Status -eq 'Running' };" ^
  "$proc = Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.ProcessName -match 'VNPT|Plugin' };" ^
  "if ($svc -or $proc) { Write-Host '      [DAT] Dich vu/Tien trinh VNPT-CA Plugin dang chay.' -ForegroundColor Green } else { Write-Host '      [CHUA DAT] Chua thay dich vu/tien trinh VNPT-CA Plugin dang chay.' -ForegroundColor Red };" ^
  "$now = Get-Date;" ^
  "$certs = Get-ChildItem -Path 'Cert:\CurrentUser\My' -ErrorAction SilentlyContinue | Where-Object { ($_.Issuer -match 'VNPT' -or $_.Subject -match 'VNPT' -or $_.FriendlyName -match 'VNPT') -and $_.NotAfter -gt $now };" ^
  "if ($certs) { Write-Host ('      [DAT] Tim thay ' + @($certs).Count + ' chung thu so VNPT-CA con han:') -ForegroundColor Green; foreach ($c in $certs) { Write-Host ('            - ' + $c.Subject + ' | Han: ' + $c.NotAfter.ToString('dd/MM/yyyy')) } } else { Write-Host '      [CHUA DAT] Chua thay chung thu so VNPT-CA con han trong CurrentUser\My.' -ForegroundColor Red; Write-Host '                 (Thu rut/cam lai USB Token hoac mo VNPT-CA Token Manager)' }"
echo.

:: ---------------------------------------------------------
:: Buoc 4: Don dep file tam & tuy chon go ban cu
:: ---------------------------------------------------------
echo [4/5] Don dep file tam:
if exist "%TEMP_DIR%" (
    set "DO_CLEAN="
    set /p "DO_CLEAN=Ban co muon xoa thu muc giai nen tam trong %%TEMP%%? (Y/N): "
    if /i "!DO_CLEAN!"=="Y" (
        rmdir /s /q "%TEMP_DIR%"
        echo       Da xoa thu muc tam (file .zip goc van duoc giu nguyen).
    ) else (
        echo       Giu lai thu muc tam: "%TEMP_DIR%"
    )
) else (
    echo       Khong co thu muc tam can xoa.
)

set "DO_UNINSTALL="
set /p "DO_UNINSTALL=Ban co muon mo Control Panel (Uninstall) de go ban Plugin cu bang tay? (Y/N): "
if /i "%DO_UNINSTALL%"=="Y" (
    start "" appwiz.cpl
)
echo.

:: ---------------------------------------------------------
:: Buoc 5: Mo trang VNPT-BHXH
:: ---------------------------------------------------------
echo [5/5] Hoan tat:
set "OPEN_WEB="
set /p "OPEN_WEB=Ban co muon mo trang https://kekhai.vnpt-bhxh.vn/tdtt ngay bay gio? (Y/N): "
if /i "%OPEN_WEB%"=="Y" (
    start "" "https://kekhai.vnpt-bhxh.vn/tdtt"
)

echo.
echo =========================================================
echo   XONG! Neu trinh duyet dang mo, nhan Ctrl + F5 roi bam
echo   "Lay thong tin chu ky so".
echo =========================================================
pause
endlocal
