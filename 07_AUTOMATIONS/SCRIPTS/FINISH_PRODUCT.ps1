Clear-Host
$root = "C:\Users\qcbus\Desktop\PDF-GOLDMINE"
$db = "$root\09_SALES_DATA\MASTER_PRODUCT_DATABASE.csv"

Write-Host "PDF-GOLDMINE | FINISH PRODUCT" -ForegroundColor Green
Write-Host ""

$productNumber = Read-Host "Product number? Example: RP-002"
$title = Read-Host "Product title exactly as used in folder"

$safeTitle = ($title -replace '[^a-zA-Z0-9]+','_').Trim('_')
$folderName = "$productNumber`_$safeTitle"

$project = "$root\02_PDF_PROJECTS\$folderName"
$upload = "$root\06_UPLOAD_READY\$folderName"
$archive = "$root\14_ARCHIVE\$folderName"

if (!(Test-Path $project)) {
    Write-Host "Project folder not found:" -ForegroundColor Red
    Write-Host $project
    Pause
    exit
}

Write-Host ""
Write-Host "Answer these final improvement questions." -ForegroundColor Yellow

$worked = Read-Host "What worked well?"
$annoying = Read-Host "What was annoying or slow?"
$missing = Read-Host "What was missing?"
$automate = Read-Host "What should be automated next?"
$salesNotes = Read-Host "Any sales/marketing notes?"

@"
LESSONS LEARNED

Product:
$productNumber - $title

What worked well:
$worked

What was annoying or slow:
$annoying

What was missing:
$missing

What should be automated next:
$automate

Sales / marketing notes:
$salesNotes

Date finished:
$(Get-Date -Format yyyy-MM-dd)
"@ | Set-Content "$project\LESSONS_LEARNED.txt"

Write-Host ""
$confirm = Read-Host "Mark this product as COMPLETED and copy it to archive? Type YES"

if ($confirm -ne "YES") {
    Write-Host "Cancelled. Lessons saved, but product not archived." -ForegroundColor Yellow
    Pause
    exit
}

New-Item -ItemType Directory -Force -Path $archive | Out-Null

Copy-Item -Path "$project\*" -Destination $archive -Recurse -Force

if (Test-Path $upload) {
    Copy-Item -Path "$upload" -Destination "$archive\UPLOAD_READY_COPY" -Recurse -Force
}

if (Test-Path $db) {
    $rows = Import-Csv $db
    foreach ($row in $rows) {
        if ($row.ProductNumber -eq $productNumber) {
            $row.Status = "Completed"
            $row.DateFinished = Get-Date -Format yyyy-MM-dd
        }
    }
    $rows | Export-Csv $db -NoTypeInformation
}

Write-Host ""
Write-Host "Product marked complete and archived." -ForegroundColor Green
Write-Host "Archive folder:"
Write-Host $archive -ForegroundColor Yellow

Pause
