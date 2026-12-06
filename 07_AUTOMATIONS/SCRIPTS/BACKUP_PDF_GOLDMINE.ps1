Clear-Host
$root = "C:\Users\qcbus\Desktop\PDF-GOLDMINE"
$backupRoot = "$root\00_BACKUPS"
$date = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$zip = "$backupRoot\PDF-GOLDMINE_BACKUP_$date.zip"

Write-Host "PDF-GOLDMINE | BACKUP SYSTEM" -ForegroundColor Green
Write-Host "Creating backup..." -ForegroundColor Yellow

New-Item -ItemType Directory -Force -Path $backupRoot | Out-Null

Compress-Archive -Path "$root\*" -DestinationPath $zip -Force

Write-Host ""
Write-Host "Backup created:" -ForegroundColor Green
Write-Host $zip
Pause
