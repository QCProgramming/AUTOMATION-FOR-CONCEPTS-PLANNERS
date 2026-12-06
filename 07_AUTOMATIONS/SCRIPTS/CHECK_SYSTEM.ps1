Clear-Host
$root = "C:\Users\qcbus\Desktop\PDF-GOLDMINE"

Write-Host "PDF-GOLDMINE | SYSTEM CHECK" -ForegroundColor Green
Write-Host "===========================" -ForegroundColor Green
Write-Host ""

$requiredFolders = @(
"00_BACKUPS",
"01_BRAND",
"02_PDF_PROJECTS",
"03_COVERS",
"04_FINAL_EXPORTS",
"05_SOCIAL_MEDIA",
"06_UPLOAD_READY",
"07_AUTOMATIONS",
"08_MARKETING",
"09_SALES_DATA",
"10_WEBSITE",
"11_TEMPLATES",
"12_IDEAS",
"13_PROMPTS",
"14_ARCHIVE",
"15_AI_SYSTEM",
"07_AUTOMATIONS\SETTINGS",
"07_AUTOMATIONS\SCRIPTS"
)

$requiredFiles = @(
"01_BRAND\BRAND_BIBLE.txt",
"07_AUTOMATIONS\SETTINGS\DEFAULT_SETTINGS.json",
"07_AUTOMATIONS\START_NEW_PDF.bat",
"07_AUTOMATIONS\CHANGE_SETTINGS.bat",
"07_AUTOMATIONS\REVIEW_SETTINGS.bat",
"07_AUTOMATIONS\BACKUP_PDF_GOLDMINE.bat",
"07_AUTOMATIONS\OPEN_DASHBOARD.bat",
"07_AUTOMATIONS\SCORE_PRODUCT.bat",
"07_AUTOMATIONS\FINISH_PRODUCT.bat",
"09_SALES_DATA\MASTER_PRODUCT_DATABASE.csv",
"09_SALES_DATA\MASTER_TASK_TRACKER.csv",
"09_SALES_DATA\MASTER_CONTENT_TRACKER.csv",
"09_SALES_DATA\MASTER_KPI_DASHBOARD.csv",
"15_AI_SYSTEM\START_HERE.txt",
"15_AI_SYSTEM\MASTER_WORKFLOW.txt",
"15_AI_SYSTEM\STATUS_DEFINITIONS.txt"
)

$missingFolders = @()
$missingFiles = @()

foreach ($folder in $requiredFolders) {
    if (!(Test-Path "$root\$folder")) {
        $missingFolders += $folder
    }
}

foreach ($file in $requiredFiles) {
    if (!(Test-Path "$root\$file")) {
        $missingFiles += $file
    }
}

if ($missingFolders.Count -eq 0 -and $missingFiles.Count -eq 0) {
    Write-Host "SYSTEM STATUS: COMPLETE" -ForegroundColor Green
    Write-Host "Everything required is present."
} else {
    Write-Host "SYSTEM STATUS: NEEDS ATTENTION" -ForegroundColor Red
    Write-Host ""

    if ($missingFolders.Count -gt 0) {
        Write-Host "MISSING FOLDERS:" -ForegroundColor Yellow
        foreach ($item in $missingFolders) {
            Write-Host "- $item" -ForegroundColor Red
        }
        Write-Host ""
    }

    if ($missingFiles.Count -gt 0) {
        Write-Host "MISSING FILES:" -ForegroundColor Yellow
        foreach ($item in $missingFiles) {
            Write-Host "- $item" -ForegroundColor Red
        }
        Write-Host ""
    }
}

Write-Host ""
Write-Host "RECOMMENDED NEXT ACTION:" -ForegroundColor Cyan

if ($missingFolders.Count -eq 0 -and $missingFiles.Count -eq 0) {
    Write-Host "You can start creating new PDFs with START_NEW_PDF.bat."
} else {
    Write-Host "Re-run the missing setup steps or create the missing files."
}

Write-Host ""
Pause
