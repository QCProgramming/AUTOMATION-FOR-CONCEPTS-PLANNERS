Clear-Host
$root = "C:\Users\qcbus\Desktop\PDF-GOLDMINE"
$report = "$root\SYSTEM_HEALTH_REPORT.txt"

"PDF-GOLDMINE SYSTEM HEALTH REPORT" | Out-File $report
"Generated: $(Get-Date)" | Add-Content $report
"" | Add-Content $report

$issues = 0

function Add-Issue($text) {
    $script:issues++
    "ISSUE: $text" | Add-Content $script:report
}

"=== ROOT CHECK ===" | Add-Content $report

$requiredRoot = @(
"00_BACKUPS","01_BRAND","02_PDF_PROJECTS","03_COVERS","04_FINAL_EXPORTS",
"05_SOCIAL_MEDIA","06_UPLOAD_READY","07_AUTOMATIONS","08_MARKETING",
"09_SALES_DATA","10_WEBSITE","11_TEMPLATES","12_IDEAS","13_PROMPTS",
"14_ARCHIVE","15_AI_SYSTEM"
)

foreach ($folder in $requiredRoot) {
    if (!(Test-Path "$root\$folder")) {
        Add-Issue "Missing root folder: $folder"
    }
}

"" | Add-Content $report
"=== BAD BLANK FOLDER CHECK ===" | Add-Content $report

$badFolders = @(
"$root\02_PDF_PROJECTS\_",
"$root\06_UPLOAD_READY\_",
"$root\09_SALES_DATA\_"
)

foreach ($folder in $badFolders) {
    if (Test-Path $folder) {
        Add-Issue "Bad blank folder still exists: $folder"
    }
}

"" | Add-Content $report
"=== REQUIRED AUTOMATION FILES ===" | Add-Content $report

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
"07_AUTOMATIONS\CHECK_SYSTEM.bat",
"07_AUTOMATIONS\RUN_PRODUCTION_ENGINE.bat",
"09_SALES_DATA\MASTER_PRODUCT_DATABASE.csv",
"09_SALES_DATA\MASTER_TASK_TRACKER.csv",
"09_SALES_DATA\MASTER_CONTENT_TRACKER.csv",
"09_SALES_DATA\MASTER_KPI_DASHBOARD.csv",
"15_AI_SYSTEM\START_HERE.txt",
"15_AI_SYSTEM\MASTER_WORKFLOW.txt",
"15_AI_SYSTEM\STATUS_DEFINITIONS.txt",
"15_AI_SYSTEM\HOW_TO_USE_EVERYTHING.txt"
)

foreach ($file in $requiredFiles) {
    if (!(Test-Path "$root\$file")) {
        Add-Issue "Missing required file: $file"
    }
}

"" | Add-Content $report
"=== PRODUCT PROJECT CHECK ===" | Add-Content $report

$productRoot = "$root\02_PDF_PROJECTS"

if (Test-Path $productRoot) {
    Get-ChildItem $productRoot -Directory | Where-Object { $_.Name -ne "_MASTER_PRODUCT_TEMPLATE" } | ForEach-Object {
        $project = $_.FullName
        $name = $_.Name

        $requiredSubfolders = @(
        "01_PROMPTS","02_CANVA","03_EXPORTS","04_THUMBNAILS",
        "05_MOCKUPS","06_UPLOADS","07_MARKETING","08_FINAL"
        )

        foreach ($sub in $requiredSubfolders) {
            if (!(Test-Path "$project\$sub")) {
                Add-Issue "$name missing subfolder: $sub"
            }
        }

        if (!(Test-Path "$project\01_PROMPTS\PRODUCT_INTAKE.txt")) {
            Add-Issue "$name missing PRODUCT_INTAKE.txt"
        }

        if (!(Test-Path "$project\01_PROMPTS\MASTER_CREATION_PROMPT.txt")) {
            Add-Issue "$name missing MASTER_CREATION_PROMPT.txt"
        }
    }
}

"" | Add-Content $report
"=== UPLOAD READY CHECK ===" | Add-Content $report

$uploadRoot = "$root\06_UPLOAD_READY"

if (Test-Path $uploadRoot) {
    Get-ChildItem $uploadRoot -Directory | ForEach-Object {
        $upload = $_.FullName
        $name = $_.Name

        $requiredUploadFolders = @(
        "01_FINAL_FILES","02_LISTING_COPY","03_SOCIAL_POSTS",
        "04_VIDEO_PROMPTS","05_UPLOAD_LINKS","06_DONE_CHECKLIST"
        )

        foreach ($sub in $requiredUploadFolders) {
            if (!(Test-Path "$upload\$sub")) {
                Add-Issue "$name upload-ready missing: $sub"
            }
        }
    }
}

"" | Add-Content $report
"=== FINAL STATUS ===" | Add-Content $report

if ($issues -eq 0) {
    "SYSTEM STATUS: CLEAN" | Add-Content $report
    "No critical issues found." | Add-Content $report
} else {
    "SYSTEM STATUS: NEEDS ATTENTION" | Add-Content $report
    "Total issues found: $issues" | Add-Content $report
}

notepad $report
