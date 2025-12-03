# Create Upload Package - Exclude Unnecessary Files
# This script creates a clean package ready for upload

Write-Host "=== Creating Upload Package ===" -ForegroundColor Cyan
Write-Host ""

$sourcePath = Get-Location
$packagePath = "$sourcePath\..\crm-upload-package"

# Create package directory
if (Test-Path $packagePath) {
    Remove-Item $packagePath -Recurse -Force
}
New-Item -ItemType Directory -Path $packagePath | Out-Null

Write-Host "Step 1: Copying files..." -ForegroundColor Green

# Files and folders to copy
$itemsToCopy = @(
    "app",
    "bootstrap",
    "config",
    "database",
    "public",
    "resources",
    "routes",
    "storage",
    "scripts",
    "artisan",
    "composer.json",
    "composer.lock",
    "package.json",
    "webpack.mix.js",
    "phpunit.xml",
    "README.md",
    ".htaccess"
)

foreach ($item in $itemsToCopy) {
    $source = Join-Path $sourcePath $item
    if (Test-Path $source) {
        Copy-Item -Path $source -Destination $packagePath -Recurse -Force
        Write-Host "  ✓ Copied: $item" -ForegroundColor Gray
    }
}

Write-Host ""
Write-Host "Step 2: Cleaning up unnecessary files..." -ForegroundColor Green

# Remove log files from storage
$logPath = Join-Path $packagePath "storage\logs"
if (Test-Path $logPath) {
    Get-ChildItem -Path $logPath -Filter "*.log" | Remove-Item -Force
    Write-Host "  ✓ Removed log files" -ForegroundColor Gray
}

# Remove cache files
$cachePaths = @(
    "storage\framework\cache\*",
    "storage\framework\sessions\*",
    "storage\framework\views\*",
    "bootstrap\cache\*.php"
)

foreach ($cachePath in $cachePaths) {
    $fullPath = Join-Path $packagePath $cachePath
    if (Test-Path $fullPath) {
        Remove-Item -Path $fullPath -Recurse -Force -ErrorAction SilentlyContinue
    }
}

Write-Host "  ✓ Cleaned cache files" -ForegroundColor Gray

Write-Host ""
Write-Host "Step 3: Creating .env.example..." -ForegroundColor Green

# Copy .env.example if exists
if (Test-Path "$sourcePath\.env.example") {
    Copy-Item "$sourcePath\.env.example" "$packagePath\.env.example"
    Write-Host "  ✓ Created .env.example" -ForegroundColor Gray
}

Write-Host ""
Write-Host "=== Package Created ===" -ForegroundColor Cyan
Write-Host "Location: $packagePath" -ForegroundColor Yellow
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Green
Write-Host "1. Upload contents of: $packagePath" -ForegroundColor White
Write-Host "2. Upload to: /home/u414283222/domains/alemtayaz.com/public_html/newcode" -ForegroundColor White
Write-Host "3. Follow HOSTINGER_DEPLOYMENT.md for setup instructions" -ForegroundColor White
Write-Host ""

