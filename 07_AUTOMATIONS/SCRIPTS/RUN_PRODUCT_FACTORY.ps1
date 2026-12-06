$root="C:\Users\qcbus\Desktop\PDF-GOLDMINE"
$id=Read-Host "Enter Product ID example RP-002"
$name=Read-Host "Enter Product Name example Nervous System Reset Journal"
$safe=$name -replace '[^a-zA-Z0-9 ]','' -replace ' ','_'
$folder="$root\02_PDF_PROJECTS\$id`_$safe"

$subs=@(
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

foreach($s in $subs){
New-Item -ItemType Directory -Force -Path "$folder\$s" | Out-Null
}

@"
PRODUCT INTAKE

Product ID: $id
Product Name: $name
Target Customer:
Pain Point:
Transformation:
Price:
Bundle:
Main Platform:
Status: In Production
"@ | Set-Content "$folder\PRODUCT_INTAKE.txt"

@"
MASTER CREATION PROMPT

Create a complete premium sellable PDF product package for ResetPrintables.

Product Name: $name

Generate:
1. Full PDF content
2. Cover copy
3. Canva design instructions
4. Canva cover prompt
5. Thumbnail prompt
6. Mockup prompt
7. Gumroad listing
8. Payhip listing
9. Koji listing
10. SEO keywords
11. Pinterest captions
12. Instagram captions
13. Facebook captions
14. Threads captions
15. Bundle ideas
16. Upload checklist
17. Quality-control checklist

Rules:
- Premium quality
- Clear customer transformation
- Emotionally specific
- Printable
- Mobile friendly
- Minimalist ResetPrintables style
- No generic filler
- No blank pages
"@ | Set-Content "$folder\01_PROMPTS\MASTER_CREATION_PROMPT.txt"

Copy-Item "$root\00_COMMAND_CENTER\MASTER_QC_CHECKLIST.txt" "$folder\09_QC\QC_CHECKLIST.txt" -Force

Start-Process explorer.exe $folder

Write-Host "PRODUCT FACTORY CREATED:"
Write-Host $folder
