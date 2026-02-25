@echo off
chcp 65001
echo ▄▄                               ▄      
echo ██                               ▀      
echo ██ ██ ██ ▄████ ▄███▄ ▄█▀▀▀  ▀▀█▄  ▄█▀▀▀ 
echo ██ ██▄██ ██    ██ ██ ▀███▄ ▄█▀██  ▀███▄ 
echo ██  ▀██▀ ▀████ ▀███▀ ▄▄▄█▀ ▀█▄██  ▄▄▄█▀ 
echo       ██                                 
echo     ▀▀▀                                 
color 0D
timeout /t 1 /nobreak >nul
echo ██     ██ ██████   ██  ██ 
echo ██     ██ ██   ██ ███ ███ 
echo ██  █  ██ ██████   ██  ██ 
echo ██ ███ ██ ██   ██  ██  ██ 
echo  ███ ███  ██████   ██  ██ 

timeout /t 1 /nobreak >nul
echo:
echo ██   ██ ██   ██ ██   ██ ██   ██  ██████  ██████  
echo ██   ██ ██   ██  ██ ██   ██ ██  ██  ████ ██   ██ 
echo ███████ ███████   ███     ███   ██ ██ ██ ██████  
echo ██   ██      ██  ██ ██   ██ ██  ████  ██ ██   ██ 
echo ██   ██      ██ ██   ██ ██   ██  ██████  ██   ██       
echo ===========================================================
echo by lycosid8 @ github
echo ===========================================================
timeout /t 1 /nobreak >nul
echo this tool is for resetting a wb11 30-day trial.
echo:
echo proceed?
CHOICE /C:BE /N /M "[B] begin [E] exit"
IF ERRORLEVEL ==2 GOTO exit
IF ERRORLEVEL ==1 GOTO begin

:begin
echo:
ECHO starting in 5 seconds..
timeout /t 5 /nobreak >nul
echo:
echo searching...
timeout /t 3 /nobreak >nul
if exist "C:\Program Files (x86)\Stardock\WindowBlinds\WB11Config.exe" ( echo  installation found!!!

  timeout /t 1 /nobreak >nul
echo:
  echo is it closed?
  timeout /t 1 /nobreak >nul
  tasklist | findstr "WB11Config.exe" > nul

   IF ERRORLEVEL 1 ( echo  its closed!
echo:
     echo *[1/:3] removing AppData\Local\Stardock...
      rmdir /s /q "C:\Users\%USERNAME%\AppData\Local\Stardock"
       timeout /t 1 /nobreak >nul
echo:
     echo *[2/:3] removing ProgramData\Stardock\WindowBlinds
      rmdir /s /q "C:\ProgramData\Stardock\WindowBlinds"
       timeout /t 1 /nobreak >nul
echo:
     echo *[:3/:3] removing HKEY_CURRENT_USER\Software\Stardock
      reg delete HKCU\Software\Stardock /f
       timeout /t 1 /nobreak >nul
echo:
     echo trial reset!
      timeout /t 1 /nobreak >nul
echo:
       echo restart with a temporary email
     timeout /t 1 /nobreak >nul
echo:
      echo opening a temporary email website...
     timeout /t 3 /nobreak >nul
       start https://temp-mail.org/en/
echo:
echo all done! enjoy! :3
echo:
     pause
   ) else ( echo please close wb11 b4 resetting trial!!!! <8C
pause )
) else ( echo no installation found >8O
pause )
