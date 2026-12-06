Clear-Host
$root = "C:\Users\qcbus\Desktop\PDF-GOLDMINE"
$data = "$root\09_SALES_DATA"
$db = "$data\MASTER_PRODUCT_DATABASE.csv"

Write-Host "PDF-GOLDMINE DASHBOARD" -ForegroundColor Green
Write-Host "=====================" -ForegroundColor Green
Write-Host ""

if (!(Test-Path $db)) {
    Write-Host "MASTER_PRODUCT_DATABASE.csv not found." -ForegroundColor Red
    Pause
    exit
}

$products = Import-Csv $db

$total = $products.Count
$inProgress = ($products | Where-Object { $_.Status -eq "In Progress" }).Count
$completed = ($products | Where-Object { $_.Status -eq "Completed" }).Count
$published = ($products | Where-Object { $_.Status -eq "Published" }).Count
$ready = ($products | Where-Object { $_.Status -eq "Ready To Upload" }).Count

Write-Host "TOTAL PRODUCTS:      $total"
Write-Host "IN PROGRESS:         $inProgress"
Write-Host "READY TO UPLOAD:     $ready"
Write-Host "PUBLISHED:           $published"
Write-Host "COMPLETED:           $completed"
Write-Host ""

Write-Host "PRODUCT LIST" -ForegroundColor Yellow
Write-Host "------------" -ForegroundColor Yellow

foreach ($p in $products) {
    Write-Host "$($p.ProductNumber) | $($p.Title) | $($p.Status) | $($p.Price)"
}

Write-Host ""
Write-Host "MISSING CHECKS" -ForegroundColor Yellow
Write-Host "--------------" -ForegroundColor Yellow

$projectRoot = "$root\02_PDF_PROJECTS"
$uploadRoot = "$root\06_UPLOAD_READY"

foreach ($p in $products) {
    $safeTitle = ($p.Title -replace '[^a-zA-Z0-9]+','_').Trim('_')
    $folder = "$($p.ProductNumber)_$safeTitle"
    $project = "$projectRoot\$folder"
    $upload = "$uploadRoot\$folder"

    $missing = @()

    if (!(Test-Path "$project\01_PROMPTS\MASTER_CREATION_PROMPT.txt")) { $missing += "Master prompt" }
    if (!(Test-Path "$project\02_CANVA\CANVA_DESIGN_PROMPT.txt")) { $missing += "Canva prompt" }
    if (!(Test-Path "$project\08_FINAL")) { $missing += "Final folder" }
    if (!(Test-Path "$upload\06_DONE_CHECKLIST\FINAL_DONE_CHECKLIST.txt")) { $missing += "Final checklist" }

    if ($missing.Count -gt 0) {
        Write-Host "$($p.ProductNumber) missing: $($missing -join ', ')" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "NEXT ACTIONS" -ForegroundColor Cyan
Write-Host "------------" -ForegroundColor Cyan
Write-Host "1. Finish any product marked In Progress."
Write-Host "2. Export final PDF, cover, thumbnail, and mockup."
Write-Host "3. Upload products marked Ready To Upload."
Write-Host "4. Update MASTER_PRODUCT_DATABASE.csv after publishing."
Write-Host "5. Run BACKUP_PDF_GOLDMINE after major progress."
Write-Host ""

Pause
