Clear-Host
$root = "C:\Users\qcbus\Desktop\PDF-GOLDMINE"
$settingsPath = "$root\07_AUTOMATIONS\SETTINGS\DEFAULT_SETTINGS.json"

Write-Host "PDF-GOLDMINE | START NEW PDF" -ForegroundColor Green
Write-Host ""

if (!(Test-Path $settingsPath)) {
    Write-Host "Missing DEFAULT_SETTINGS.json. Run Step 1 first." -ForegroundColor Red
    Pause
    exit
}

$settings = Get-Content $settingsPath | ConvertFrom-Json

function Ask($question, $default = "") {
    if ($default -ne "") {
        $answer = Read-Host "$question [$default]"
        if ([string]::IsNullOrWhiteSpace($answer)) { return $default }
        return $answer
    } else {
        return Read-Host $question
    }
}

$productNumber = Ask "Product number? Example: RP-002"
$title = Ask "Product title?"
$type = Ask "Product type?" $settings.default_product_type
$audience = Ask "Who is this for?"
$problem = Ask "What problem does it solve?"
$transformation = Ask "What transformation does the buyer get?"
$hook = Ask "Main sales hook?"
$bonus = Ask "Bonus page or extra value?"
$price = Ask "Price?" $settings.default_price
$special = Ask "Any special changes for this PDF?"

$slug = ($title -replace '[^a-zA-Z0-9]+','_').Trim('_')
$productFolder = "$($productNumber)_$slug"

$project = "$root\02_PDF_PROJECTS\$productFolder"
$upload = "$root\06_UPLOAD_READY\$productFolder"
$sales = "$root\09_SALES_DATA\$productFolder"

$folders = @(
"$project\01_PROMPTS",
"$project\02_CANVA",
"$project\03_EXPORTS",
"$project\04_THUMBNAILS",
"$project\05_MOCKUPS",
"$project\06_UPLOADS",
"$project\07_MARKETING",
"$project\08_FINAL",
"$upload\01_FINAL_FILES",
"$upload\02_LISTING_COPY",
"$upload\03_SOCIAL_POSTS",
"$upload\04_VIDEO_PROMPTS",
"$upload\05_UPLOAD_LINKS",
"$upload\06_DONE_CHECKLIST",
"$sales"
)

foreach ($f in $folders) {
    New-Item -ItemType Directory -Force -Path $f | Out-Null
}

@"
PRODUCT INTAKE

Product Number:
$productNumber

Title:
$title

Type:
$type

Audience:
$audience

Problem:
$problem

Transformation:
$transformation

Sales Hook:
$hook

Bonus:
$bonus

Price:
$price

Brand:
$($settings.brand_name)

Design Style:
$($settings.default_design_style)

Colors:
$($settings.default_colors)

Layout:
$($settings.default_layout)

Platforms:
$($settings.default_platforms)

Special Changes:
$special
"@ | Set-Content "$project\01_PROMPTS\PRODUCT_INTAKE.txt"

@"
COPY THIS INTO CHATGPT TO CREATE THE PDF:

Create a premium sellable PDF product for $($settings.brand_name).

Title:
$title

Product Type:
$type

Audience:
$audience

Problem:
$problem

Transformation:
$transformation

Sales Hook:
$hook

Bonus Page:
$bonus

Price:
$price

Design Style:
$($settings.default_design_style)

Colors:
$($settings.default_colors)

Layout:
$($settings.default_layout)

Special Changes:
$special

Generate:
1. Cover page
2. Detailed introduction
3. How to use page
4. Complete main PDF content
5. Reflection/check-in pages if useful
6. Bonus page
7. Thank you page
8. Canva design instructions
9. Cover prompt
10. Thumbnail prompt
11. Mockup prompt
12. Product listing copy
13. SEO tags
14. Social captions
15. Video prompts
"@ | Set-Content "$project\01_PROMPTS\MASTER_CREATION_PROMPT.txt"

@"
COPY THIS INTO CANVA:

Create a premium printable PDF design for:

$title

Brand:
$($settings.brand_name)

Style:
$($settings.default_design_style)

Colors:
$($settings.default_colors)

Layout:
$($settings.default_layout)

Audience:
$audience

Mood:
Helpful, clean, premium, emotionally useful.

Avoid:
Clutter, harsh colors, tiny text, generic design, cramped pages, blank pages.
"@ | Set-Content "$project\02_CANVA\CANVA_DESIGN_PROMPT.txt"

@"
UPLOAD INSTRUCTIONS

GUMROAD:
1. Open https://gumroad.com/products/new
2. Product name: $title
3. Price: $price
4. Upload final PDF from: $project\08_FINAL
5. Paste listing copy from: $upload\02_LISTING_COPY

PAYHIP:
1. Open https://payhip.com/products/add
2. Product name: $title
3. Price: $price
4. Upload final PDF from: $project\08_FINAL

KOJI:
1. Open https://withkoji.com
2. Create digital product
3. Use same title, price, PDF, cover, and description.

WEBSITE:
1. Add product title
2. Add cover/mockup
3. Add checkout link
4. Add short description
"@ | Set-Content "$upload\05_UPLOAD_LINKS\UPLOAD_INSTRUCTIONS.txt"

@"
FINAL DONE CHECKLIST

[ ] Product intake completed
[ ] Master prompt generated
[ ] PDF content generated
[ ] Canva prompt generated
[ ] Canva design completed
[ ] Final PDF exported
[ ] Cover PNG exported
[ ] Thumbnail PNG exported
[ ] Mockup exported
[ ] Listing copy created
[ ] SEO tags created
[ ] Gumroad uploaded
[ ] Payhip uploaded
[ ] Koji uploaded
[ ] Website updated
[ ] Pinterest content created
[ ] TikTok content created
[ ] Instagram content created
[ ] Facebook content created
[ ] YouTube Shorts content created
[ ] Sales tracker updated
[ ] Product saved in upload-ready folder

COMPLETED MEANS:
Nothing is missing. The PDF can be sold and promoted.
"@ | Set-Content "$upload\06_DONE_CHECKLIST\FINAL_DONE_CHECKLIST.txt"

$masterDb = "$root\09_SALES_DATA\MASTER_PRODUCT_DATABASE.csv"
$row = "$productNumber,$title,$type,$price,In Progress,$(Get-Date -Format yyyy-MM-dd),,,,,,,,,"
Add-Content $masterDb $row

Start-Process $project
Start-Process $upload

Write-Host ""
Write-Host "NEW PDF CREATED AND TRACKED." -ForegroundColor Green
Write-Host "Use this first:"
Write-Host "$project\01_PROMPTS\MASTER_CREATION_PROMPT.txt" -ForegroundColor Yellow
Pause
