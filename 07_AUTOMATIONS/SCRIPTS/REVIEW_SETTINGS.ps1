Clear-Host
$root = "C:\Users\qcbus\Desktop\PDF-GOLDMINE"
$settingsPath = "$root\07_AUTOMATIONS\SETTINGS\DEFAULT_SETTINGS.json"

Write-Host "PDF-GOLDMINE | REVIEW CURRENT SETTINGS" -ForegroundColor Green
Write-Host ""

if (Test-Path $settingsPath) {
    Get-Content $settingsPath
} else {
    Write-Host "DEFAULT_SETTINGS.json not found." -ForegroundColor Red
}

Write-Host ""
Pause
