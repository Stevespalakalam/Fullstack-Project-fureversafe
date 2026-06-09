# Automated Cleanup Script for Furever Safe
# This script will:
# 1. Delete 404 duplicate images from grooming and walking folders
# 2. Remove unnecessary development files
# 3. Create a clean production-ready codebase

Write-Host "🧹 Starting Furever Safe Cleanup..." -ForegroundColor Cyan
Write-Host ""

$projectRoot = "c:\Users\steve\OneDrive\Desktop\Client Projects\furever safe 001"
Set-Location $projectRoot

# Track statistics
$deletedFiles = 0
$savedSpace = 0

# 1. DELETE DUPLICATE IMAGES
Write-Host "📦 Phase 1: Removing Duplicate Images..." -ForegroundColor Yellow

$duplicateFolders = @("public\images\grooming", "public\images\walking")

foreach ($folder in $duplicateFolders) {
    $fullPath = Join-Path $projectRoot $folder
    if (Test-Path $fullPath) {
        $files = Get-ChildItem -Path $fullPath -Filter "frame-*.jpg"
        foreach ($file in $files) {
            $savedSpace += $file.Length
            Remove-Item $file.FullName -Force
            $deletedFiles++
        }
        Write-Host "   ✅ Deleted $($files.Count) duplicate frames from $folder" -ForegroundColor Green
    }
}

# Delete duplicate groom-hero.jpg
$dupHero = Join-Path $projectRoot "public\new-groom-hero.jpg"
if (Test-Path $dupHero) {
    $savedSpace += (Get-Item $dupHero).Length
    Remove-Item $dupHero -Force
    $deletedFiles++
    Write-Host "   ✅ Deleted duplicate new-groom-hero.jpg" -ForegroundColor Green
}

Write-Host ""

# 2. DELETE DEVELOPMENT FILES
Write-Host "🗑️  Phase 2: Removing Development Files..." -ForegroundColor Yellow

$devFiles = @(
    "cleanup_duplicates.ps1",
    "copy_assets.ps1",
    "find_duplicates.ps1",
    "optimize_images.ps1",
    "duplicate_images.csv",
    "file_inventory.json"
)

foreach ($file in $devFiles) {
    $fullPath = Join-Path $projectRoot $file
    if (Test-Path $fullPath) {
        $savedSpace += (Get-Item $fullPath).Length
        Remove-Item $fullPath -Force
        $deletedFiles++
        Write-Host "   ✅ Deleted $file" -ForegroundColor Green
    }
}

Write-Host ""

# 3. CLEAN BUILD ARTIFACTS (optional - only if not deploying from /out)
Write-Host "🏗️  Phase 3: Cleaning Build Artifacts..." -ForegroundColor Yellow

$buildFolders = @(".next")

foreach ($folder in $buildFolders) {
    $fullPath = Join-Path $projectRoot $folder
    if (Test-Path $fullPath) {
        $size = (Get-ChildItem $fullPath -Recurse | Measure-Object -Property Length -Sum).Sum
        Remove-Item $fullPath -Recurse -Force
        $savedSpace += $size
        Write-Host "   ✅ Deleted $folder (will be regenerated on build)" -ForegroundColor Green
    }
}

Write-Host ""

# 4. CREATE .gitignore (if not exists)
Write-Host "📝 Phase 4: Creating Production .gitignore..." -ForegroundColor Yellow

$gitignoreContent = @"
# Dependencies
node_modules/
package-lock.json

# Build outputs
.next/
out/

# Development files
*.ps1
*.csv
file_inventory.json

# Environment
.env
.env.local
.env.production

# OS
.DS_Store
Thumbs.db

# IDE
.vscode/
.idea/
*.swp
*.swo

# Logs
*.log
npm-debug.log*
"@

$gitignorePath = Join-Path $projectRoot ".gitignore"
if (-not (Test-Path $gitignorePath)) {
    $gitignoreContent | Out-File -FilePath $gitignorePath -Encoding UTF8
    Write-Host "   ✅ Created .gitignore" -ForegroundColor Green
}
else {
    Write-Host "   ℹ️  .gitignore already exists (not modified)" -ForegroundColor Gray
}

Write-Host ""

# SUMMARY
Write-Host "═══════════════════════════════════════" -ForegroundColor Cyan
Write-Host "✨ CLEANUP COMPLETE!" -ForegroundColor Green
Write-Host "═══════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "📊 Statistics:" -ForegroundColor White
Write-Host "   Files Deleted: $deletedFiles" -ForegroundColor Yellow
Write-Host "   Space Saved: $([math]::Round($savedSpace / 1MB, 2)) MB" -ForegroundColor Yellow
Write-Host ""
Write-Host "🎯 Next Steps:" -ForegroundColor White
Write-Host "   1. Run: npm run build" -ForegroundColor Cyan
Write-Host "   2. Test: npx serve out" -ForegroundColor Cyan
Write-Host "   3. Deploy the /out folder to your hosting" -ForegroundColor Cyan
Write-Host ""
Write-Host "✅ Your codebase is now production-ready!" -ForegroundColor Green
