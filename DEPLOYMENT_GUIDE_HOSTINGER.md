# Deployment Guide: Laravel CRM to Hostinger

## Prerequisites

1. Hostinger account with hosting plan
2. Domain name configured
3. FTP/SSH access credentials
4. Database credentials from Hostinger

---

## Step 1: Prepare Your Local Project

### 1.1 Optimize for Production

```bash
# Install dependencies (production only)
composer install --optimize-autoloader --no-dev

# Clear and cache configuration
php artisan config:cache
php artisan route:cache
php artisan view:cache

# Generate application key (if not set)
php artisan key:generate
```

### 1.2 Create .env File for Production

Create a `.env` file with production settings:

```env
APP_NAME="CRM Alemtayaz"
APP_ENV=production
APP_KEY=base64:YOUR_APP_KEY_HERE
APP_DEBUG=false
APP_URL=https://yourdomain.com

DB_CONNECTION=mysql
DB_HOST=localhost
DB_PORT=3306
DB_DATABASE=your_database_name
DB_USERNAME=your_database_user
DB_PASSWORD=your_database_password

# Mail Configuration (if needed)
MAIL_MAILER=smtp
MAIL_HOST=smtp.hostinger.com
MAIL_PORT=587
MAIL_USERNAME=your_email@yourdomain.com
MAIL_PASSWORD=your_email_password
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=your_email@yourdomain.com
MAIL_FROM_NAME="${APP_NAME}"
```

### 1.3 Exclude Unnecessary Files

Ensure `.gitignore` includes:
```
/node_modules
/vendor
.env
.env.backup
.phpunit.result.cache
Homestead.json
Homestead.yaml
npm-debug.log
yarn-error.log
/.idea
/.vscode
```

---

## Step 2: Upload Files to Hostinger

### 2.1 Connect via FTP/SFTP

**Using FileZilla or similar FTP client:**

1. **Host**: `ftp.yourdomain.com` or IP provided by Hostinger
2. **Username**: Your FTP username
3. **Password**: Your FTP password
4. **Port**: 21 (FTP) or 22 (SFTP)

### 2.2 Upload Files

**Upload to**: `public_html/` or `public_html/your-subdomain/`

**Files to upload:**
- All files EXCEPT:
  - `node_modules/`
  - `.git/`
  - `.env` (create new one on server)
  - `storage/logs/*` (keep directory, exclude log files)

**Important**: Upload the entire Laravel project structure, not just `public/` folder.

### 2.3 Recommended Structure on Hostinger

```
public_html/
├── app/
├── bootstrap/
├── config/
├── database/
├── public/          # This is your document root
│   ├── index.php
│   ├── .htaccess
│   └── assets/
├── resources/
├── routes/
├── storage/
├── vendor/
├── .env
├── artisan
├── composer.json
└── composer.lock
```

---

## Step 3: Configure Domain and Document Root

### 3.1 Set Document Root

In Hostinger control panel (hPanel):

1. Go to **Domains** → **Manage**
2. Select your domain
3. Set **Document Root** to: `public_html/public`
   - OR if using subdomain: `public_html/subdomain/public`

### 3.2 Update .htaccess in public/

Ensure `public/.htaccess` exists:

```apache
<IfModule mod_rewrite.c>
    <IfModule mod_negotiation.c>
        Options -MultiViews -Indexes
    </IfModule>

    RewriteEngine On

    # Handle Authorization Header
    RewriteCond %{HTTP:Authorization} .
    RewriteRule .* - [E=HTTP_AUTHORIZATION:%{HTTP:Authorization}]

    # Redirect Trailing Slashes If Not A Folder...
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_URI} (.+)/$
    RewriteRule ^ %1 [L,R=301]

    # Send Requests To Front Controller...
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteRule ^ index.php [L]
</IfModule>
```

---

## Step 4: Database Setup

### 4.1 Create Database in Hostinger

1. Go to **Databases** → **MySQL Databases**
2. Create new database
3. Create database user
4. Assign user to database with ALL privileges
5. Note down:
   - Database name
   - Database username
   - Database password
   - Database host (usually `localhost`)

### 4.2 Import Database

**Option A: Via phpMyAdmin**
1. Go to **Databases** → **phpMyAdmin**
2. Select your database
3. Click **Import**
4. Upload your SQL file (`e:/u414283222_crm (1).sql`)

**Option B: Via Command Line (if SSH available)**
```bash
mysql -u your_username -p your_database_name < database.sql
```

### 4.3 Run Migrations (Optional)

If you have migrations:
```bash
php artisan migrate --force
```

---

## Step 5: Configure Environment File

### 5.1 Create .env on Server

1. Upload `.env` file to root directory (same level as `artisan`)
2. Update with Hostinger database credentials:

```env
APP_NAME="CRM Alemtayaz"
APP_ENV=production
APP_KEY=base64:YOUR_APP_KEY_HERE
APP_DEBUG=false
APP_URL=https://yourdomain.com

DB_CONNECTION=mysql
DB_HOST=localhost
DB_PORT=3306
DB_DATABASE=u123456789_crm
DB_USERNAME=u123456789_admin
DB_PASSWORD=your_hostinger_db_password
```

### 5.2 Generate App Key (if needed)

Via SSH or Hostinger Terminal:
```bash
cd public_html
php artisan key:generate
```

---

## Step 6: Set File Permissions

### 6.1 Set Permissions via SSH

If you have SSH access:

```bash
cd public_html

# Set storage permissions
chmod -R 775 storage
chmod -R 775 bootstrap/cache

# Set ownership (if needed)
chown -R your_username:your_username storage
chown -R your_username:your_username bootstrap/cache
```

### 6.2 Set Permissions via File Manager

In Hostinger File Manager:
1. Navigate to `storage/` folder
2. Right-click → **Change Permissions**
3. Set to `775` (or `755` if 775 doesn't work)
4. Check **Recursive**
5. Repeat for `bootstrap/cache/`

---

## Step 7: Install Dependencies

### 7.1 Via SSH (Recommended)

```bash
cd public_html
composer install --optimize-autoloader --no-dev
```

### 7.2 Via Hostinger Terminal

If SSH not available, use Hostinger's Terminal feature:
1. Go to **Advanced** → **Terminal**
2. Navigate to your project
3. Run composer commands

---

## Step 8: Clear and Cache

```bash
php artisan config:cache
php artisan route:cache
php artisan view:cache
php artisan optimize
```

---

## Step 9: Configure Storage Link

```bash
php artisan storage:link
```

This creates a symbolic link from `public/storage` to `storage/app/public`

---

## Step 10: Test Your Application

1. Visit your domain: `https://yourdomain.com`
2. Check if application loads
3. Test login functionality
4. Verify database connection

---

## Troubleshooting

### Issue: 500 Internal Server Error

**Solutions:**
1. Check `.env` file exists and is configured correctly
2. Verify file permissions (storage, bootstrap/cache)
3. Check `storage/logs/laravel.log` for errors
4. Ensure `APP_DEBUG=false` in production

### Issue: Database Connection Error

**Solutions:**
1. Verify database credentials in `.env`
2. Check database host (usually `localhost`)
3. Ensure database user has proper permissions
4. Verify database exists in phpMyAdmin

### Issue: File Permissions Error

**Solutions:**
1. Set `storage/` to 775 or 755
2. Set `bootstrap/cache/` to 775 or 755
3. Ensure web server can write to these directories

### Issue: Route Not Found (404)

**Solutions:**
1. Run `php artisan route:cache`
2. Check `.htaccess` in `public/` folder
3. Verify document root is set to `public/` folder
4. Check if mod_rewrite is enabled

### Issue: Composer Not Found

**Solutions:**
1. Use Hostinger's Terminal with built-in composer
2. Or upload `vendor/` folder from local
3. Or use Hostinger's one-click installer if available

---

## Security Checklist

- [ ] Set `APP_DEBUG=false` in production
- [ ] Use strong `APP_KEY`
- [ ] Use HTTPS (SSL certificate)
- [ ] Set proper file permissions
- [ ] Don't expose `.env` file
- [ ] Use strong database passwords
- [ ] Enable firewall if available
- [ ] Regular backups

---

## Post-Deployment

### 1. Set Up Cron Jobs

In Hostinger Cron Jobs:
```bash
* * * * * cd /home/username/public_html && php artisan schedule:run >> /dev/null 2>&1
```

### 2. Set Up Backups

Configure automatic backups in Hostinger control panel.

### 3. Monitor Logs

Regularly check `storage/logs/laravel.log` for errors.

---

## Quick Deployment Script

Create a deployment script for future updates:

```bash
#!/bin/bash
# deploy.sh

echo "Starting deployment..."

# Pull latest changes (if using git)
# git pull origin main

# Install dependencies
composer install --optimize-autoloader --no-dev

# Run migrations
php artisan migrate --force

# Clear caches
php artisan config:clear
php artisan route:clear
php artisan view:clear

# Cache for production
php artisan config:cache
php artisan route:cache
php artisan view:cache

# Optimize
php artisan optimize

echo "Deployment complete!"
```

---

## Contact Hostinger Support

If you encounter issues:
- **Live Chat**: Available in hPanel
- **Support Ticket**: Submit via Hostinger support
- **Knowledge Base**: https://support.hostinger.com

---

## Notes

- Hostinger usually provides PHP 7.4+ which is compatible with Laravel
- Ensure PHP version is 7.4 or higher
- Some Hostinger plans may have limitations on SSH access
- Check Hostinger's Laravel-specific documentation for any special requirements

