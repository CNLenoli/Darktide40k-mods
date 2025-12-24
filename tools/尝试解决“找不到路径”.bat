@echo off
echo Starting Darktide patcher from %~dp0...
"%~dp0tools\dtkit-patch" --toggle "%~dp0bundle"
if errorlevel 1 goto failure
pause
exit
:failure
echo Error patching the Darktide bundle database. See logs.
pause
exit