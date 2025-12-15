@echo off
rem Run as Admin to delete system temp folders
start cleanmgr

call DeleteContents C:\Temp
echo=

rem C:\Windows\Temp
call DeleteContents %windir%\Temp
echo=

rem C:\Users\ChrisTorng\AppData\Local\Temp
call DeleteContents %temp%
echo=

rem C:\Users\ChrisTorng\.cache
call DeleteContents %userprofile%\.cache
echo=

rem C:\Users\ChrisTorng\AppData\LocalLow\Temp
call DeleteContents %userprofile%\AppData\LocalLow\Temp
echo=

rem C:\Users\ChrisTorng\AppData\Local\npm-cache
call DeleteContents %userprofile%\AppData\Local\npm-cache
echo=

rem http-cache: C:\Users\ChrisTorng\AppData\Local\NuGet\v3-cache
rem global-packages: C:\Users\ChrisTorng\.nuget\packages\
rem temp: C:\Users\ChrisTorng\AppData\Local\Temp\NuGetScratch
rem plugins-cache: C:\Users\ChrisTorng\AppData\Local\NuGet\plugins-cache
rem dotnet nuget locals all --clear
rem echo=

net stop wuauserv
net stop bits

rem C:\Windows\SoftwareDistribution
call DeleteContents %windir%\SoftwareDistribution

net start bits
net start wuauserv
echo=

pause