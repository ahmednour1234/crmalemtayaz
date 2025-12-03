<?php
/**
 * Prepare Laravel Project for Deployment to Hostinger
 * Run this script before uploading to server
 */

echo "=== Preparing Project for Deployment ===\n\n";

$basePath = __DIR__ . '/..';

// Step 1: Check .env file
echo "Step 1: Checking .env file...\n";
$envFile = "$basePath/.env";
if (!file_exists($envFile)) {
    echo "  ⚠ .env file not found. Creating from .env.example...\n";
    if (file_exists("$basePath/.env.example")) {
        copy("$basePath/.env.example", $envFile);
        echo "  ✓ Created .env file\n";
    } else {
        echo "  ✗ .env.example not found. Please create .env manually.\n";
    }
} else {
    echo "  ✓ .env file exists\n";
}

// Step 2: Check storage permissions
echo "\nStep 2: Checking storage permissions...\n";
$storagePath = "$basePath/storage";
$cachePath = "$basePath/bootstrap/cache";

if (is_dir($storagePath)) {
    echo "  ✓ storage/ directory exists\n";
} else {
    echo "  ✗ storage/ directory not found\n";
}

if (is_dir($cachePath)) {
    echo "  ✓ bootstrap/cache/ directory exists\n";
} else {
    echo "  ✗ bootstrap/cache/ directory not found\n";
}

// Step 3: Create deployment checklist
echo "\nStep 3: Creating deployment checklist...\n";
$checklist = <<<'CHECKLIST'
# Deployment Checklist for Hostinger

## Before Upload
- [ ] Run: composer install --optimize-autoloader --no-dev
- [ ] Run: php artisan config:cache
- [ ] Run: php artisan route:cache
- [ ] Run: php artisan view:cache
- [ ] Update .env with production settings
- [ ] Set APP_DEBUG=false
- [ ] Set APP_ENV=production
- [ ] Verify APP_KEY is set

## Files to Upload
- [ ] Upload entire project to public_html/
- [ ] Exclude: node_modules/, .git/, .env (create new on server)
- [ ] Ensure public/ folder is accessible

## On Server
- [ ] Set document root to: public_html/public
- [ ] Create database in Hostinger
- [ ] Import SQL file via phpMyAdmin
- [ ] Update .env with server database credentials
- [ ] Set permissions: storage/ (775), bootstrap/cache/ (775)
- [ ] Run: php artisan storage:link
- [ ] Run: php artisan optimize

## After Deployment
- [ ] Test website: https://yourdomain.com
- [ ] Test login functionality
- [ ] Verify database connection
- [ ] Check storage/logs/laravel.log for errors
- [ ] Set up cron jobs if needed
- [ ] Configure SSL certificate
- [ ] Set up backups

CHECKLIST;

file_put_contents("$basePath/DEPLOYMENT_CHECKLIST.md", $checklist);
echo "  ✓ Created DEPLOYMENT_CHECKLIST.md\n";

// Step 4: Create production .env template
echo "\nStep 4: Creating production .env template...\n";
$envTemplate = <<<'ENV'
# Production Environment Configuration
# Copy this to .env on server and update with your values

APP_NAME="CRM Alemtayaz"
APP_ENV=production
APP_KEY=
APP_DEBUG=false
APP_URL=https://yourdomain.com

LOG_CHANNEL=stack
LOG_LEVEL=error

DB_CONNECTION=mysql
DB_HOST=localhost
DB_PORT=3306
DB_DATABASE=your_database_name
DB_USERNAME=your_database_user
DB_PASSWORD=your_database_password

BROADCAST_DRIVER=log
CACHE_DRIVER=file
FILESYSTEM_DRIVER=local
QUEUE_CONNECTION=sync
SESSION_DRIVER=file
SESSION_LIFETIME=120

REDIS_HOST=127.0.0.1
REDIS_PASSWORD=null
REDIS_PORT=6379

MAIL_MAILER=smtp
MAIL_HOST=smtp.hostinger.com
MAIL_PORT=587
MAIL_USERNAME=your_email@yourdomain.com
MAIL_PASSWORD=your_email_password
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=your_email@yourdomain.com
MAIL_FROM_NAME="${APP_NAME}"

AWS_ACCESS_KEY_ID=
AWS_SECRET_ACCESS_KEY=
AWS_DEFAULT_REGION=us-east-1
AWS_BUCKET=
AWS_USE_PATH_STYLE_ENDPOINT=false

PUSHER_APP_ID=
PUSHER_APP_KEY=
PUSHER_APP_SECRET=
PUSHER_APP_CLUSTER=mt1

MIX_PUSHER_APP_KEY="${PUSHER_APP_KEY}"
MIX_PUSHER_APP_CLUSTER="${PUSHER_APP_CLUSTER}"

ENV;

file_put_contents("$basePath/.env.production", $envTemplate);
echo "  ✓ Created .env.production template\n";

// Step 5: Check for sensitive files
echo "\nStep 5: Checking for sensitive files...\n";
$sensitiveFiles = [
    '.env',
    '.env.backup',
    'composer.phar',
    'package-lock.json',
    'yarn.lock',
];

foreach ($sensitiveFiles as $file) {
    if (file_exists("$basePath/$file")) {
        echo "  ⚠ Found: $file (ensure this is in .gitignore)\n";
    }
}

// Summary
echo "\n=== Preparation Summary ===\n";
echo "✓ Project prepared for deployment\n";
echo "✓ Created deployment checklist\n";
echo "✓ Created production .env template\n";
echo "\nNext steps:\n";
echo "1. Review DEPLOYMENT_CHECKLIST.md\n";
echo "2. Update .env.production with your values\n";
echo "3. Run: composer install --optimize-autoloader --no-dev\n";
echo "4. Upload files to Hostinger\n";
echo "5. Follow DEPLOYMENT_GUIDE_HOSTINGER.md\n";
echo "\n✅ Ready for deployment!\n";

