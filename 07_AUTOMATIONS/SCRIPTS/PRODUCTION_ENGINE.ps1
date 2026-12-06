Clear-Host
$root = "C:\Users\qcbus\Desktop\PDF-GOLDMINE"

Write-Host "PDF-GOLDMINE | PRODUCTION ENGINE" -ForegroundColor Green
Write-Host ""

$productNumber = Read-Host "Product number? Example: RP-002"
$title = Read-Host "Product title exactly as used in folder"

$safeTitle = ($title -replace '[^a-zA-Z0-9]+','_').Trim('_')
$folderName = "$productNumber`_$safeTitle"

$project = "$root\02_PDF_PROJECTS\$folderName"
$upload = "$root\06_UPLOAD_READY\$folderName"

if (!(Test-Path $project)) {
    Write-Host "Project folder not found. Run START_NEW_PDF first." -ForegroundColor Red
    Pause
    exit
}

$intakePath = "$project\01_PROMPTS\PRODUCT_INTAKE.txt"

if (Test-Path $intakePath) {
    $intake = Get-Content $intakePath -Raw
} else {
    $intake = "No intake file found. Use product title and default brand settings."
}

$kit = "$project\01_PROMPTS\PRODUCTION_KIT"
New-Item -ItemType Directory -Force -Path $kit | Out-Null

@"
COPY INTO CHATGPT — FULL PDF GENERATION

Use the following intake to create a complete premium sellable PDF product.

$intake

Generate the complete product from start to finish.

Include:
1. Cover page text
2. Detailed introduction page
3. How to use page
4. Full main PDF content
5. Weekly reflection pages if relevant
6. Bonus page
7. Thank you page
8. Canva layout instructions
9. Cover design prompt
10. Thumbnail prompt
11. Mockup prompt
12. Product listing copy
13. SEO tags
14. Pinterest content
15. Instagram captions
16. TikTok captions
17. Facebook captions
18. YouTube Shorts ideas
19. Video prompts
20. Final upload checklist

Formatting:
- Printable
- Mobile-friendly
- Premium
- Clear
- No blank pages
- No confusing layout
"@ | Set-Content "$kit\01_COPY_INTO_CHATGPT_FULL_PDF_PROMPT.txt"

@"
COPY INTO CANVA — FULL DESIGN PROMPT

Create a premium printable PDF design using this product information:

$intake

Design requirements:
- US Letter 8.5 x 11
- Printable and mobile-friendly
- Clean margins
- Elegant headings
- Easy-to-read body text
- Premium minimalist style
- No clutter
- No blank pages
- Clear cover
- Strong thumbnail readability
- Export-ready PDF layout

Create:
1. Cover page
2. Introduction page
3. How-to-use page
4. Main content pages
5. Bonus page
6. Thank you page
"@ | Set-Content "$kit\02_COPY_INTO_CANVA_DESIGN_PROMPT.txt"

@"
COVER PROMPT

Create a premium digital product cover for:

$title

Use the intake below:
$intake

The cover should look:
- Clean
- Premium
- Printable
- Emotionally appealing
- Easy to read on mobile
- Strong enough for Gumroad, Payhip, Pinterest, and website thumbnails
"@ | Set-Content "$kit\03_COVER_PROMPT.txt"

@"
THUMBNAIL PROMPT

Create a clean high-converting product thumbnail for:

$title

Rules:
- Title must be readable on mobile
- Use premium minimal design
- Show the product clearly
- Avoid clutter
- Make it look clickable
"@ | Set-Content "$kit\04_THUMBNAIL_PROMPT.txt"

@"
MOCKUP PROMPT

Create a realistic digital product mockup for:

$title

Show:
- PDF cover
- 2-3 inside pages
- Soft desk scene
- Minimal premium background
- Clean printable product presentation
"@ | Set-Content "$kit\05_MOCKUP_PROMPT.txt"

@"
LISTING COPY PROMPT

Using this intake:

$intake

Generate:
1. Product title
2. Short product description
3. Full sales description
4. What's included
5. Who it is for
6. Benefits
7. Digital download disclaimer
8. Personal use license note
9. 20 SEO tags
10. 5 alternate product titles
"@ | Set-Content "$kit\06_LISTING_COPY_PROMPT.txt"

@"
SOCIAL CONTENT PROMPT

Using this intake:

$intake

Generate:
- 10 Pinterest pin titles
- 10 Pinterest pin descriptions
- 10 Instagram captions
- 10 TikTok captions
- 10 Facebook captions
- 10 YouTube Shorts titles
- 30 hashtags
- 10 emotional hooks
- 10 direct-sale hooks
- 10 educational hooks
"@ | Set-Content "$kit\07_SOCIAL_CONTENT_PROMPT.txt"

@"
VIDEO PROMPT GENERATOR

Using this intake:

$intake

Generate video prompts for:
1. Higgsfield
2. Canva video
3. CapCut
4. TikTok/Reels
5. Pinterest idea pin

Create:
- 5 aesthetic product mockup videos
- 5 emotional problem/solution videos
- 5 page-flip videos
- 5 faceless promo videos
"@ | Set-Content "$kit\08_VIDEO_PROMPT_GENERATOR.txt"

@"
WHERE EVERYTHING GOES

1. ChatGPT full PDF output:
Paste into Canva, Designrr, or your PDF builder.

2. Canva design prompt:
Paste into Canva Magic Design or Canva document workflow.

3. Cover:
Save to:
$project\03_EXPORTS
$project\04_THUMBNAILS
$upload\01_FINAL_FILES

4. Final PDF:
Save to:
$project\08_FINAL
$upload\01_FINAL_FILES

5. Mockups:
Save to:
$project\05_MOCKUPS
$upload\01_FINAL_FILES

6. Listing copy:
Save to:
$upload\02_LISTING_COPY

7. Social captions:
Save to:
$upload\03_SOCIAL_POSTS

8. Video prompts:
Save to:
$upload\04_VIDEO_PROMPTS

9. Upload instructions:
Use:
$upload\05_UPLOAD_LINKS

10. Completion checklist:
Use:
$upload\06_DONE_CHECKLIST
"@ | Set-Content "$kit\09_WHERE_EVERYTHING_GOES.txt"

Start-Process $kit

Write-Host ""
Write-Host "PRODUCTION KIT CREATED." -ForegroundColor Green
Write-Host "Use the files inside:"
Write-Host $kit -ForegroundColor Yellow
Pause
