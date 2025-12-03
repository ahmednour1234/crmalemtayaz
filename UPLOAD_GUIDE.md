# 📤 Upload Project to Hostinger - Step by Step

## Your Server Information

- **Domain**: `newcode.alemtayaz.com`
- **FTP/SFTP Host**: `145.14.149.22`
- **Port**: `65002` (SFTP) or `21` (FTP)
- **Username**: `u414283222`
- **Password**: `n3W]^eM+|;m?`
- **Upload Path**: `/home/u414283222/domains/alemtayaz.com/public_html/newcode`

---

## 🚀 Quick Upload Steps

### Step 1: Download FileZilla (Free FTP Client)

Download from: https://filezilla-project.org/download.php?type=client

### Step 2: Connect to Server

1. Open FileZilla
2. Click **File** → **Site Manager** (or press `Ctrl+S`)
3. Click **New Site**
4. Enter these details:
   ```
   Protocol: SFTP - SSH File Transfer Protocol
   Host: 145.14.149.22
   Port: 65002
   Logon Type: Normal
   User: u414283222
   Password: n3W]^eM+|;m?
   ```
5. Click **Connect**

### Step 3: Navigate to Upload Location

**In FileZilla (Right side - Remote server):**
- Navigate to: `/home/u414283222/domains/alemtayaz.com/public_html/newcode`
- If folder doesn't exist, create it (Right-click → Create directory)

### Step 4: Upload Files

**In FileZilla (Left side - Local files):**
- Navigate to your project folder: `E:\xampp\htdocs\xampp\crm alemtayaz`

**Select and upload these folders/files:**
- ✅ `app/` (entire folder)
- ✅ `bootstrap/` (entire folder)
- ✅ `config/` (entire folder)
- ✅ `database/` (entire folder)
- ✅ `public/` (entire folder)
- ✅ `resources/` (entire folder)
- ✅ `routes/` (entire folder)
- ✅ `storage/` (entire folder - but exclude `storage/logs/*.log` files)
- ✅ `scripts/` (entire folder)
- ✅ `artisan` (file)
- ✅ `composer.json` (file)
- ✅ `composer.lock` (file)
- ✅ `.htaccess` (if exists in root)

**❌ DO NOT Upload:**
- `node_modules/` (too large, not needed)
- `.git/` (version control)
- `.env` (create new on server)
- `vendor/` (will install on server via composer)
- `storage/logs/*.log` (log files)

### Step 5: Upload Method

**Option A: Drag and Drop**
- Select folders/files on left (local)
- Drag to right side (remote server)
- Wait for upload to complete

**Option B: Right-click Upload**
- Select folders/files on left
- Right-click → **Upload**
- Wait for upload

**Upload time**: 15-30 minutes depending on file size

---

## 🔧 After Upload - Server Setup

### Connect via SSH

```bash
ssh -p 65002 u414283222@145.14.149.22
# Password: n3W]^eM+|;m?
```

### Run These Commands

```bash
# Navigate to project
cd /home/u414283222/domains/alemtayaz.com/public_html/newcode

# Set permissions
chmod -R 775 storage
chmod -R 775 bootstrap/cache

# Install dependencies
composer install --optimize-autoloader --no-dev

# Create .env file
cp .env.example .env
# Or create manually: nano .env

# Generate app key
php artisan key:generate

# Create storage link
php artisan storage:link

# Cache for production
php artisan config:cache
php artisan route:cache
php artisan view:cache
php artisan optimize
```

### Configure .env File

Edit `.env` file on server:

```env
APP_NAME="CRM Alemtayaz"
APP_ENV=production
APP_DEBUG=false
APP_URL=https://newcode.alemtayaz.com

DB_CONNECTION=mysql
DB_HOST=localhost
DB_PORT=3306
DB_DATABASE=your_database_name
DB_USERNAME=your_database_user
DB_PASSWORD=your_database_password
```

### Database Setup

1. Go to Hostinger hPanel
2. **Databases** → **MySQL Databases**
3. Create database and user
4. Import SQL file via **phpMyAdmin**
5. Update `.env` with database credentials

### Set Document Root

In Hostinger hPanel:
1. **Domains** → **Manage**
2. Select `newcode.alemtayaz.com`
3. Set **Document Root** to: `/home/u414283222/domains/alemtayaz.com/public_html/newcode/public`

---

## ✅ Test Your Site

Visit: `https://newcode.alemtayaz.com`

---

## 🆘 Troubleshooting

### Can't Connect via FTP
- Check internet connection
- Verify credentials
- Try port 21 (FTP) instead of 65002
- Contact Hostinger support

### Upload Fails
- Check server disk space
- Try uploading smaller batches
- Check file permissions

### 500 Error After Upload
- Check `.env` file exists
- Verify file permissions (storage, bootstrap/cache)
- Check `storage/logs/laravel.log` for errors

---

## 📝 Quick Reference

**FTP Connection:**
- Host: `145.14.149.22`
- Port: `65002`
- User: `u414283222`
- Pass: `n3W]^eM+|;m?`

**SSH Connection:**
```bash
ssh -p 65002 u414283222@145.14.149.22
```

**Project Path:**
```
/home/u414283222/domains/alemtayaz.com/public_html/newcode
```

**Document Root:**
```
/home/u414283222/domains/alemtayaz.com/public_html/newcode/public
```

---

## 🎯 Upload Checklist

- [ ] Downloaded FileZilla
- [ ] Connected to server
- [ ] Navigated to correct directory
- [ ] Uploaded all necessary files
- [ ] Excluded node_modules, .git, .env
- [ ] Connected via SSH
- [ ] Set file permissions
- [ ] Installed composer dependencies
- [ ] Created .env file
- [ ] Configured database
- [ ] Set document root
- [ ] Tested website

---

**Ready to upload!** Follow the steps above and your project will be live on `newcode.alemtayaz.com` 🚀

