#!/bin/bash
# Deployment Script for Hostinger
# Domain: newcode.alemtayaz.com
# Path: /home/u414283222/domains/alemtayaz.com/public_html/newcode

echo "=== Laravel CRM Deployment to Hostinger ==="
echo "Domain: newcode.alemtayaz.com"
echo "Path: /home/u414283222/domains/alemtayaz.com/public_html/newcode"
echo ""

# SSH Connection Details
SSH_HOST="145.14.149.22"
SSH_PORT="65002"
SSH_USER="u414283222"
SSH_PASSWORD="n3W]^eM+|;m?"
REMOTE_PATH="/home/u414283222/domains/alemtayaz.com/public_html/newcode"

# Local project path
LOCAL_PATH=$(pwd)

echo "Step 1: Preparing local files..."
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

echo "✓ Local files prepared"
echo ""

echo "Step 2: Uploading files to server..."
echo "This may take a few minutes..."

# Use rsync or scp to upload files
# Exclude unnecessary files
rsync -avz --progress \
    --exclude 'node_modules' \
    --exclude '.git' \
    --exclude '.env' \
    --exclude 'storage/logs/*' \
    --exclude 'storage/framework/cache/*' \
    --exclude 'storage/framework/sessions/*' \
    --exclude 'storage/framework/views/*' \
    -e "ssh -p $SSH_PORT" \
    $LOCAL_PATH/ $SSH_USER@$SSH_HOST:$REMOTE_PATH/

echo "✓ Files uploaded"
echo ""

echo "Step 3: Running deployment commands on server..."
echo "You will be prompted for SSH password: $SSH_PASSWORD"
echo ""

# SSH commands to run on server
ssh -p $SSH_PORT $SSH_USER@$SSH_HOST << EOF
cd $REMOTE_PATH

# Set permissions
chmod -R 775 storage
chmod -R 775 bootstrap/cache

# Install dependencies (if needed)
composer install --optimize-autoloader --no-dev --quiet

# Run migrations (if needed)
# php artisan migrate --force

# Create storage link
php artisan storage:link

# Clear and cache
php artisan config:clear
php artisan route:clear
php artisan view:clear
php artisan config:cache
php artisan route:cache
php artisan view:cache

# Optimize
php artisan optimize

echo "✓ Deployment complete on server"
EOF

echo ""
echo "=== Deployment Complete ==="
echo "Visit: https://newcode.alemtayaz.com"
echo ""
echo "Next steps:"
echo "1. Create/update .env file on server with production settings"
echo "2. Import database via phpMyAdmin"
echo "3. Test the application"
echo ""

