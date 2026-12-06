Clear-Host
$root = "C:\Users\qcbus\Desktop\PDF-GOLDMINE"
$settingsPath = "$root\07_AUTOMATIONS\SETTINGS\DEFAULT_SETTINGS.json"

Write-Host "PDF-GOLDMINE | CHANGE DEFAULT SETTINGS" -ForegroundColor Yellow
Write-Host ""
Write-Host "This will overwrite your saved defaults." -ForegroundColor Red
$confirm = Read-Host "Are you sure? Type YES to continue"

if ($confirm -ne "YES") {
    Write-Host "Cancelled. No settings changed." -ForegroundColor Cyan
    Pause
    exit
}

function Ask($label, $default) {
    $answer = Read-Host "$label [$default]"
    if ([string]::IsNullOrWhiteSpace($answer)) { return $default }
    return $answer
}

$brand = Ask "Brand name" "ResetPrintables"
$price = Ask "Default price" "9.99"
$type = Ask "Default product type" "Journal"
$layout = Ask "Default layout" "Two prompts per page with generous white space"
$style = Ask "Default design style" "Minimalist, premium, calming, soft neutral"
$colors = Ask "Default colors" "Soft cream, sage green, blush, warm beige, soft gray"
$platforms = Ask "Default platforms" "Gumroad, Payhip, Koji, Pinterest, TikTok, Instagram, Facebook, YouTube Shorts"

$json = @{
    brand_name = $brand
    default_price = $price
    default_product_type = $type
    default_layout = $layout
    default_design_style = $style
    default_colors = $colors
    default_platforms = $platforms
    default_status = "In Progress"
    root_folder = $root
} | ConvertTo-Json -Depth 5

$json | Set-Content $settingsPath

Write-Host ""
Write-Host "Default settings updated." -ForegroundColor Green
Pause
