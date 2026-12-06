@echo off
title PDF-GOLDMINE COMMAND CENTER
color 0A

:menu
cls
echo ==========================================
echo        PDF-GOLDMINE COMMAND CENTER
echo ==========================================
echo.
echo 1. Start New PDF
echo 2. Review Settings
echo 3. Change Settings
echo 4. Open Dashboard
echo 5. Score Product
echo 6. Finish Product
echo 7. Check System
echo 8. Backup System
echo 9. Open Main Folder
echo 10. Open AI System Guide
echo 11. Run Production Engine
echo 12. System Health Check
echo 0. Exit
echo.
set /p choice=Choose an option: 

if "%choice%"=="1" start "" "C:\Users\qcbus\Desktop\PDF-GOLDMINE\07_AUTOMATIONS\START_NEW_PDF.bat"
if "%choice%"=="2" start "" "C:\Users\qcbus\Desktop\PDF-GOLDMINE\07_AUTOMATIONS\REVIEW_SETTINGS.bat"
if "%choice%"=="3" start "" "C:\Users\qcbus\Desktop\PDF-GOLDMINE\07_AUTOMATIONS\CHANGE_SETTINGS.bat"
if "%choice%"=="4" start "" "C:\Users\qcbus\Desktop\PDF-GOLDMINE\07_AUTOMATIONS\OPEN_DASHBOARD.bat"
if "%choice%"=="5" start "" "C:\Users\qcbus\Desktop\PDF-GOLDMINE\07_AUTOMATIONS\SCORE_PRODUCT.bat"
if "%choice%"=="6" start "" "C:\Users\qcbus\Desktop\PDF-GOLDMINE\07_AUTOMATIONS\FINISH_PRODUCT.bat"
if "%choice%"=="7" start "" "C:\Users\qcbus\Desktop\PDF-GOLDMINE\07_AUTOMATIONS\CHECK_SYSTEM.bat"
if "%choice%"=="8" start "" "C:\Users\qcbus\Desktop\PDF-GOLDMINE\07_AUTOMATIONS\BACKUP_PDF_GOLDMINE.bat"
if "%choice%"=="9" start "" "C:\Users\qcbus\Desktop\PDF-GOLDMINE"
if "%choice%"=="10" start "" "C:\Users\qcbus\Desktop\PDF-GOLDMINE\15_AI_SYSTEM"
if "%choice%"=="11" start "" "C:\Users\qcbus\Desktop\PDF-GOLDMINE\07_AUTOMATIONS\RUN_PRODUCTION_ENGINE.bat"
if "%choice%"=="12" start "" "C:\Users\qcbus\Desktop\PDF-GOLDMINE\07_AUTOMATIONS\SYSTEM_HEALTH_CHECK.bat"
if "%choice%"=="0" exit

timeout /t 1 >nul
goto menu
