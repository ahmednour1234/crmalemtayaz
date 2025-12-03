# PowerShell Deployment Script for Hostinger
# Domain: newcode.alemtayaz.com
# Path: /home/u414283222/domains/alemtayaz.com/public_html/newcode

Write-Host "=== Laravel CRM Deployment to Hostinger ===" -ForegroundColor Cyan
Write-Host "Domain: newcode.alemtayaz.com" -ForegroundColor Yellow
Write-Host "Path: /home/u414283222/domains/alemtayaz.com/public_html/newcode" -ForegroundColor Yellow
Write-Host ""

# SSH Connection Details
$SSH_HOST = "145.14.149.22"
$SSH_PORT = "65002"
$SSH_USER = "u414283222"
$SSH_PASSWORD = "n3W]^eM+|;m?"
$REMOTE_PATH = "/home/u414283222/domains/alemtayaz.com/public_html/newcode"

# Local project path
$LOCAL_PATH = Get-Location

Write-Host "Step 1: Preparing local files..." -ForegroundColor Green
# Install production dependencies
composer install --optimize-autoloader --no-dev --quiet

# Clear caches
php artisan config:clear
php artisan route:clear
php artisan view:clear

# Cache for production
php artisan config:cache
php artisan route:cache
php artisan view:cache

Write-Host "✓ Local files prepared" -ForegroundColor Green
Write-Host ""

Write-Host "Step 2: Instructions for manual upload..." -ForegroundColor Yellow
Write-Host ""
Write-Host "Option 1: Use FileZilla or WinSCP" -ForegroundColor Cyan
Write-Host "  Host: $SSH_HOST" -ForegroundColor White
Write-Host "  Port: $SSH_PORT" -ForegroundColor White
Write-Host "  Username: $SSH_USER" -ForegroundColor White
Write-Host "  Password: $SSH_PASSWORD" -ForegroundColor White
Write-Host "  Remote Path: $REMOTE_PATH" -ForegroundColor White
Write-Host ""
Write-Host "Option 2: Use SSH (PuTTY or Windows Terminal)" -ForegroundColor Cyan
Write-Host "  Command: ssh -p $SSH_PORT $SSH_USER@$SSH_HOST" -ForegroundColor White
Write-Host "  Password: $SSH_PASSWORD" -ForegroundColor White
Write-Host ""

Write-Host "Step 3: After uploading, run these commands on server:" -ForegroundColor Yellow
Write-Host ""
Write-Host "cd $REMOTE_PATH" -ForegroundColor White
Write-Host "chmod -R 775 storage" -ForegroundColor White
Write-Host "chmod -R 775 bootstrap/cache" -ForegroundColor White
Write-Host "composer install --optimize-autoloader --no-dev" -ForegroundColor White
Write-Host "php artisan storage:link" -ForegroundColor White
Write-Host "php artisan config:cache" -ForegroundColor White
Write-Host "php artisan route:cache" -ForegroundColor White
Write-Host "php artisan view:cache" -ForegroundColor White
Write-Host "php artisan optimize" -ForegroundColor White
Write-Host ""

Write-Host "=== Deployment Instructions Complete ===" -ForegroundColor Cyan
Write-Host "Visit: https://newcode.alemtayaz.com" -ForegroundColor Green
Write-Host ""

