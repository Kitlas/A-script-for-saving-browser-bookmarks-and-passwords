@echo off
chcp 65001 >nul
echo ==============================
echo  Browser Backup Setup
echo ==============================

mkdir "C:\Scripts" 2>nul
mkdir "C:\Scripts\nirsoft" 2>nul

echo [1/3] Creating backup script...
powershell -ExecutionPolicy Bypass -Command "[System.IO.File]::WriteAllText('C:\Scripts\browser_backup.ps1', [System.IO.File]::ReadAllText('%~dp0browser_backup.ps1', [System.Text.Encoding]::UTF8), [System.Text.Encoding]::UTF8)"

echo [2/3] Registering scheduled task...
powershell -ExecutionPolicy Bypass -Command "$user = $env:USERDOMAIN + '\' + $env:USERNAME; $t1 = New-ScheduledTaskTrigger -AtLogOn -User $user; $t2 = New-ScheduledTaskTrigger -Weekly -DaysOfWeek Monday -At '03:00'; $a = New-ScheduledTaskAction -Execute 'PowerShell.exe' -Argument '-ExecutionPolicy Bypass -WindowStyle Hidden -File C:\Scripts\browser_backup.ps1'; Register-ScheduledTask -TaskName 'BrowserBackup' -Action $a -Trigger @($t1,$t2) -RunLevel Highest -Force"

echo [3/3] Running first backup...
powershell -ExecutionPolicy Bypass -File "C:\Scripts\browser_backup.ps1"

echo ==============================
echo  Done! Backup will run:
echo  - Every login to Windows
echo  - Every Monday at 03:00
echo ==============================
pause
