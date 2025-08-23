@echo off
:: Prepare log directory
if not exist logs (
    mkdir logs
)

:: Check for wget
if not exist wget.exe (
    echo Downloading dependency...
    curl -L -O https://eternallybored.org/misc/wget/1.21.4/64/wget.exe > logs\curl.txt 2>&1
    if errorlevel 1 (
        echo Failed to download wget. Exiting.
        exit /b 1
    )
    echo Done!
)

:: Validate URL
if "%1"=="" (
    echo Please supply a URL.
    exit /b 1
)

:: Clone website
echo Cloning %1...
wget.exe --recursive --page-requisites --adjust-extension --span-hosts -e robots=off --convert-links --restrict-file-names=windows --domains %1 --no-parent %1 > logs\wget.txt 2>&1
if errorlevel 1 (
    echo Failed to clone website. Exiting.
    exit /b 1
)

:: Convert URLs to local
echo Converting URLs...
for /r %1 %%f in (*.txt *.html *.css *.js) do (
    powershell -Command "(Get-Content %%f) -replace '%1','./' | Set-Content %%f" > logs\regex0.txt 2>&1
    powershell -Command "(Get-Content %%f) -replace 'www.%1','./' | Set-Content %%f" > logs\regex1.txt 2>&1
    powershell -Command "(Get-Content %%f) -replace 'http://%1','./' | Set-Content %%f" > logs\regex2.txt 2>&1
    powershell -Command "(Get-Content %%f) -replace 'https://www.%1','./' | Set-Content %%f" > logs\regex3.txt 2>&1
    powershell -Command "(Get-Content %%f) -replace 'https://%1','./' | Set-Content %%f" > logs\regex4.txt 2>&1
    powershell -Command "(Get-Content %%f) -replace '\.\.','\.' | Set-Content %%f" > logs\regex5.txt 2>&1
)

echo Done!
pause
