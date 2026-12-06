Clear-Host
$root = "C:\Users\qcbus\Desktop\PDF-GOLDMINE"
$db = "$root\09_SALES_DATA\MASTER_PRODUCT_DATABASE.csv"

Write-Host "PDF-GOLDMINE | PRODUCT SCORECARD" -ForegroundColor Green
Write-Host ""

function AskScore($label) {
    do {
        $score = Read-Host "$label (1-10)"
    } until ($score -as [int] -and [int]$score -ge 1 -and [int]$score -le 10)
    return [int]$score
}

$productNumber = Read-Host "Product number? Example: RP-002"
$title = Read-Host "Product title?"

$pain = AskScore "Pain level"
$demand = AskScore "Demand level"
$hook = AskScore "Emotional hook strength"
$visual = AskScore "Visual appeal"
$transformation = AskScore "Transformation strength"
$bundle = AskScore "Bundle potential"
$market = AskScore "Marketability"

$total = $pain + $demand + $hook + $visual + $transformation + $bundle + $market

$status = if ($total -ge 55) {
    "Strong Product"
} elseif ($total -ge 45) {
    "Publishable"
} else {
    "Needs Improvement"
}

$scoreFolder = "$root\09_SALES_DATA\SCORECARDS"
New-Item -ItemType Directory -Force -Path $scoreFolder | Out-Null

@"
PRODUCT SCORECARD

Product Number:
$productNumber

Title:
$title

Pain Level:
$pain / 10

Demand Level:
$demand / 10

Emotional Hook:
$hook / 10

Visual Appeal:
$visual / 10

Transformation Strength:
$transformation / 10

Bundle Potential:
$bundle / 10

Marketability:
$market / 10

TOTAL SCORE:
$total / 70

STATUS:
$status

RULE:
55+ = Strong Product
45-54 = Publishable
Below 45 = Improve before publishing
"@ | Set-Content "$scoreFolder\$productNumber`_SCORECARD.txt"

Write-Host ""
Write-Host "TOTAL SCORE: $total / 70" -ForegroundColor Yellow
Write-Host "STATUS: $status" -ForegroundColor Green
Write-Host ""

if ($total -lt 45) {
    Write-Host "Do not publish yet. Improve title, audience, hook, design, or offer." -ForegroundColor Red
}

Pause
