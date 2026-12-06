$root="C:\Users\qcbus\Desktop\PDF-GOLDMINE"
$product=Read-Host "Enter product name"
$id=Read-Host "Enter product ID example RP-002"
$safe=$product -replace '[^a-zA-Z0-9 ]','' -replace ' ','_'
$folder="$root\02_PDF_PROJECTS\$id`_$safe"

$subfolders=@(
"01_PROMPTS",
"02_CANVA",
"03_EXPORTS",
"04_THUMBNAILS",
"05_MOCKUPS",
"06_UPLOADS",
"07_MARKETING",
"08_FINAL",
"09_QC",
"10_ANALYTICS"
)

foreach($s in $subfolders){
New-Item -ItemType Directory -Force -Path "$folder\$s" | Out-Null
}

Copy-Item "$root\16_OPERATIONS\QC\MASTER_QC_CHECKLIST.txt" "$folder\09_QC\QC_CHECKLIST.txt" -Force

@"
PRODUCT STATUS

Product ID: $id
Product Name: $product

STEP 1: Generate PDF content
STEP 2: Create Canva design
STEP 3: Export files
STEP 4: Create marketing assets
STEP 5: Upload
STEP 6: Complete QC
STEP 7: Track analytics
"@ | Set-Content "$folder\README_PRODUCT_STATUS.txt"

Write-Host "New product factory folder created:"
Write-Host $folder
