# Hostinger Deployment - Specific Instructions

## Your Server Details

- **Domain**: `newcode.alemtayaz.com`
- **SSH Host**: `145.14.149.22`
- **SSH Port**: `65002`
- **SSH Username**: `u414283222`
- **SSH Password**: `n3W]^eM+|;m?`
- **Remote Path**: `/home/u414283222/domains/alemtayaz.com/public_html/newcode`

---

## Quick Deployment Steps

### Step 1: Prepare Files Locally

```bash
# Install production dependencies
composer install --optimize-autoloader --no-dev

# Clear and cache
php artisan config:clear
php artisan route:clear
php artisan view:clear
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

### Step 2: Connect to Server

**Using SSH:**
```bash
ssh -p 65002 u414283222@145.14.149.22
# Password: n3W]^eM+|;m?
```

**Using FileZilla/WinSCP:**
- **Host**: `145.14.149.22`
- **Port**: `65002`
- **Protocol**: SFTP
- **Username**: `u414283222`
- **Password**: `n3W]^eM+|;m?`

### Step 3: Upload Files

Upload all files to: `/home/u414283222/domains/alemtayaz.com/public_html/newcode`

**Exclude these:**
- `node_modules/`
- `.git/`
- `.env` (create new on server)
- `storage/logs/*` (keep directory, exclude files)

### Step 4: Configure on Server

After uploading, SSH into server and run:

```bash
cd /home/u414283222/domains/alemtayaz.com/public_html/newcode

# Set permissions
chmod -R 775 storage
chmod -R 775 bootstrap/cache

# Install dependencies
composer install --optimize-autoloader --no-dev

# Create storage link
php artisan storage:link

# Cache for production
php artisan config:cache
php artisan route:cache
php artisan view:cache
php artisan optimize
```

### Step 5: Configure .env File

Create `.env` file on server:

```env
APP_NAME="CRM Alemtayaz"
APP_ENV=production
APP_KEY=base64:YOUR_APP_KEY_HERE
APP_DEBUG=false
APP_URL=https://newcode.alemtayaz.com

DB_CONNECTION=mysql
DB_HOST=localhost
DB_PORT=3306
DB_DATABASE=your_database_name
DB_USERNAME=your_database_user
DB_PASSWORD=your_database_password
```

Generate app key:
```bash
php artisan key:generate
```

### Step 6: Database Setup

1. Go to Hostinger hPanel → **Databases** → **MySQL Databases**
2. Create database and user
3. Import your SQL file via phpMyAdmin
4. Update `.env` with database credentials

### Step 7: Set Document Root

In Hostinger hPanel:
1. Go to **Domains** → **Manage**
2. Select `newcode.alemtayaz.com`
3. Set **Document Root** to: `/home/u414283222/domains/alemtayaz.com/public_html/newcode/public`

### Step 8: Test

Visit: `https://newcode.alemtayaz.com`

---

## Important Commands for Server

```bash
# Connect to server
ssh -p 65002 u414283222@145.14.149.22

# Navigate to project
cd /home/u414283222/domains/alemtayaz.com/public_html/newcode

# Check PHP version
php -v

# Check composer
composer --version

# View logs
tail -f storage/logs/laravel.log

# Clear cache
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear
```

---

## Troubleshooting

### Permission Denied
```bash
chmod -R 775 storage
chmod -R 775 bootstrap/cache
```

### 500 Error
```bash
# Check logs
tail -f storage/logs/laravel.log

# Verify .env exists
ls -la .env

# Check permissions
ls -la storage/
```

### Database Connection Error
- Verify database credentials in `.env`
- Check database exists in phpMyAdmin
- Ensure database user has proper permissions

---

## Security Notes

⚠️ **Important**: After deployment, change SSH password in Hostinger hPanel for security.

---

## Quick Reference

- **SSH Command**: `ssh -p 65002 u414283222@145.14.149.22`
- **Project Path**: `/home/u414283222/domains/alemtayaz.com/public_html/newcode`
- **Document Root**: `/home/u414283222/domains/alemtayaz.com/public_html/newcode/public`
- **Domain**: `https://newcode.alemtayaz.com`

