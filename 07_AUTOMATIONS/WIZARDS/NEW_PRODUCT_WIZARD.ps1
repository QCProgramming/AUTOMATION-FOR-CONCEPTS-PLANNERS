Clear-Host
$root = "C:\Users\qcbus\Desktop\PDF-GOLDMINE"

function Ask($q, $default="") {
    if ($default -ne "") {
        $a = Read-Host "$q [$default]"
        if ([string]::IsNullOrWhiteSpace($a)) { return $default }
        return $a
    }
    return Read-Host $q
}

Write-Host "PDF-GOLDMINE | PERFECT PRODUCT WIZARD" -ForegroundColor Green
Write-Host ""

$productNumber = Ask "Product number? Example: RP-002"
$productTitle = Ask "Product title?"
$isBundle = Ask "Is this a bundle? Yes/No" "No"
$productType = Ask "Product type? Journal, workbook, guide, checklist, bundle?" "Journal"
$audience = Ask "Who is this for?"
$problem = Ask "What problem does it solve?"
$transformation = Ask "What transformation does it create?"
$price = Ask "Price?" "9.99"
$bonus = Ask "Bonus page or extra value?"
$leadMagnet = Ask "Should it create a free lead magnet? Yes/No" "Yes"
$contentPackage = Ask "Generate full content marketing package? Yes/No" "Yes"

$slug = ($productTitle -replace '[^a-zA-Z0-9]+','_').Trim('_')

if ($isBundle -eq "Yes") {
    $folder = "$root\16_BUNDLES\$productNumber`_$slug"
} else {
    $folder = "$root\02_PDF_PROJECTS\$productNumber`_$slug"
}

$upload = "$root\06_UPLOAD_READY\$productNumber`_$slug"

$folders = @(
"$folder\01_INTAKE",
"$folder\02_PDF_CONTENT",
"$folder\03_DOWNLOADABLE_PDF",
"$folder\04_CANVA_DESIGN",
"$folder\05_COVER_THUMBNAIL_MOCKUP",
"$folder\06_LISTING_COPY",
"$folder\07_CONTENT_ENGINE",
"$folder\08_BUNDLE_ENGINE",
"$folder\09_LEAD_MAGNET",
"$folder\10_FINAL",
"$upload\01_FINAL_FILES",
"$upload\02_LISTING_COPY",
"$upload\03_SOCIAL_POSTS",
"$upload\04_VIDEO_PROMPTS",
"$upload\05_UPLOAD_LINKS",
"$upload\06_DONE_CHECKLIST"
)

foreach ($f in $folders) {
    New-Item -ItemType Directory -Force -Path $f | Out-Null
}

@"
PRODUCT INTAKE

Product Number:
$productNumber

Product Title:
$productTitle

Is Bundle:
$isBundle

Product Type:
$productType

Audience:
$audience

Problem:
$problem

Transformation:
$transformation

Price:
$price

Bonus:
$bonus

Lead Magnet:
$leadMagnet

Content Package:
$contentPackage
"@ | Set-Content "$folder\01_INTAKE\PRODUCT_INTAKE.txt"

@"
COPY INTO CHATGPT — CREATE DOWNLOADABLE PDF

Create a complete, premium, sellable, downloadable PDF product.

Product:
$productTitle

Audience:
$audience

Problem:
$problem

Transformation:
$transformation

Type:
$productType

Price:
$price

Bonus:
$bonus

Requirements:
- Generate the full PDF content in organized page-by-page format.
- Include cover page, introduction, how-to-use page, main content, bonus page, thank-you page.
- Design it cleanly in ResetPrintables style.
- Make it printable and mobile-friendly.
- Use soft cream, sage green, blush, warm beige, and soft gray.
- Use elegant headings and clean body text.
- No blank pages.
- No clutter.
- No grids unless specifically useful.
- If this is a journal, use two prompts per page with generous writing space.
- At the end, create a downloadable PDF file if possible.
- Also create DOCX text if possible.
"@ | Set-Content "$folder\02_PDF_CONTENT\CHATGPT_DOWNLOADABLE_PDF_PROMPT.txt"

@"
COPY INTO CANVA

Create a premium printable PDF design for:

$productTitle

Style:
Minimalist, calming, premium, soft neutral, elegant, spacious.

Use:
- Soft cream background
- Sage green accents
- Elegant serif headings
- Clean sans-serif body text
- Large readable spacing
- Mobile-friendly layout
- Printable US Letter design

Create:
1. Cover
2. Intro
3. How-to-use
4. Main content pages
5. Bonus page
6. Thank-you page
7. Export-ready PDF layout
"@ | Set-Content "$folder\04_CANVA_DESIGN\CANVA_DESIGN_PROMPT.txt"

@"
LISTING COPY PROMPT

Create sales copy for:

$productTitle

Generate:
1. Gumroad title
2. Payhip title
3. Short description
4. Full product description
5. What's included
6. Who this is for
7. Benefits
8. Digital download disclaimer
9. Personal-use note
10. 20 SEO tags
11. 5 alternate titles
12. Website product section copy
"@ | Set-Content "$folder\06_LISTING_COPY\LISTING_COPY_PROMPT.txt"

@"
MASTER VIDEO CONTENT ENGINE PROMPT
RESETPRINTABLES VERSION

Product Name:
$productTitle

Target Audience:
$audience

Transformation:
$transformation

Product Description:
$problem

Generate:
1. Content strategy
2. 10 TikTok ideas
3. 10 Instagram Reel ideas
4. 10 YouTube Shorts ideas
5. 20 Pinterest titles
6. 20 Pinterest descriptions
7. 20 Pinterest keyword sets
8. 10 Facebook posts
9. 10 Threads posts
10. CapCut instructions
11. Canva asset concepts
12. 30-day content calendar
13. CTA bank
14. Hook bank

Assume:
- ChatGPT
- Canva Free
- CapCut Free
- Gumroad
- Payhip
- Website
"@ | Set-Content "$folder\07_CONTENT_ENGINE\MASTER_VIDEO_CONTENT_ENGINE_PROMPT.txt"

@"
BUNDLE ENGINE PROMPT

Product:
$productTitle

Audience:
$audience

Transformation:
$transformation

Generate:
1. Bundle ideas
2. Bundle name
3. Related PDFs that should go inside
4. Bundle price
5. Bundle sales angle
6. Bundle product description
7. Upsell copy
8. Cross-sell recommendations
9. Lead magnet idea
10. Thank-you page upsell text
"@ | Set-Content "$folder\08_BUNDLE_ENGINE\BUNDLE_ENGINE_PROMPT.txt"

@"
FINAL COMPLETION CHECKLIST

[ ] Intake complete
[ ] Downloadable PDF created
[ ] PDF saved in 03_DOWNLOADABLE_PDF
[ ] Canva design created
[ ] Final PDF exported
[ ] Cover exported
[ ] Thumbnail exported
[ ] Mockup exported
[ ] Listing copy generated
[ ] Gumroad upload ready
[ ] Payhip upload ready
[ ] Website section ready
[ ] Pinterest content generated
[ ] TikTok content generated
[ ] Instagram content generated
[ ] YouTube content generated
[ ] Facebook content generated
[ ] Threads content generated
[ ] Bundle suggestion generated
[ ] Lead magnet generated if selected
[ ] Upload-ready folder complete
[ ] Product tracked

COMPLETE MEANS:
This product is ready to sell and promote.
"@ | Set-Content "$upload\06_DONE_CHECKLIST\FINAL_DONE_CHECKLIST.txt"

Start-Process $folder
Start-Process $upload

Write-Host ""
Write-Host "PRODUCT WIZARD COMPLETE." -ForegroundColor Green
Write-Host "Everything has been created and organized."
Pause
