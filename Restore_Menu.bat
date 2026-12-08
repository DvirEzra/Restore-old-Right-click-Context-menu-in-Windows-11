@echo off
title Restore Old Context Menu in Windows 11

set "VBS=%TEMP%\restore_menu_msg.vbs"

:: Show initial message box with warning icon
echo MsgBox "Restore the old Context Menu in Windows 11", vbExclamation, "Restore Menu" > "%VBS%"
cscript //nologo "%VBS%"
if exist "%VBS%" del /f /q "%VBS%"

:: Add the registry keys (both are needed on newer Windows 11 builds, e.g. 26H2 / Nov 2026 updates)
reg.exe add "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /f /ve
set ERR=%errorlevel%
reg.exe add "HKCU\Software\Classes\CLSID\{51668040-5e31-4023-bbe3-149163bd80f1}\InprocServer32" /f /ve
if %errorlevel% neq 0 set ERR=%errorlevel%

if %ERR% neq 0 (
    :: Show error message box
    echo MsgBox "Error: Could not apply the change. Please try running the script as an administrator.", vbCritical, "Error" > "%VBS%"
    cscript //nologo "%VBS%"
) else (
    :: Show success message box
    echo MsgBox "The change was successful! Please restart File Explorer using Task Manager.", vbInformation, "Success" > "%VBS%"
    cscript //nologo "%VBS%"
)

:: Clean up
if exist "%VBS%" del /f /q "%VBS%"
