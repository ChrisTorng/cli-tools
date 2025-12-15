@echo off
rem Ableton Live will crash while in ASIO, after resume from hibernation.
rem If set to MMX/DirectX before hibernate, it may consume CPU up to 50% afterward.
rem Only "No Audio" is the safe option for hibernation.

echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo                                                    Checking Ableton...
echo.

tasklist | find /i "Ableton Live 1" > nul
if "%ERRORLEVEL%"=="0" (
    echo                              Ableton is running, disable ASIO and set to No Audio to hibernate.
    echo.
    pause
)

shutdown /h
