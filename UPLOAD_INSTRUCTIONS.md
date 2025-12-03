# Upload Instructions - Hostinger

## Your Server Details
- **FTP/SFTP Host**: `145.14.149.22`
- **Port**: `65002` (SFTP) or `21` (FTP)
- **Username**: `u414283222`
- **Password**: `n3W]^eM+|;m?`
- **Upload Path**: `/home/u414283222/domains/alemtayaz.com/public_html/newcode`
- **Domain**: `newcode.alemtayaz.com`

---

## Method 1: Using FileZilla (Recommended)

### Step 1: Download FileZilla
Download from: https://filezilla-project.org/

### Step 2: Connect to Server
1. Open FileZilla
2. Click **File** → **Site Manager** → **New Site**
3. Enter:
   - **Host**: `sftp://145.14.149.22` (use `sftp://` prefix)
   - **Port**: `65002`
   - **Protocol**: SFTP - SSH File Transfer Protocol
   - **Logon Type**: Normal
   - **User**: `u414283222`
   - **Password**: `n3W]^eM+|;m?`
4. Click **Connect**

### Step 3: Upload Files
1. **Left side (Local)**: Navigate to your project folder
2. **Right side (Remote)**: Navigate to `/home/u414283222/domains/alemtayaz.com/public_html/newcode`
3. **Select files to upload**:
   - Select ALL files and folders EXCEPT:
     - ❌ `node_modules/` (don't upload)
     - ❌ `.git/` (don't upload)
     - ❌ `.env` (create new on server)
     - ❌ `storage/logs/*.log` (keep directory, exclude log files)
     - ❌ `vendor/` (will install on server)
4. **Drag and drop** or **Right-click** → **Upload**

### Step 4: Upload Progress
- Wait for upload to complete (may take 10-30 minutes depending on file size)
- Ensure all files are uploaded successfully

---

## Method 2: Using WinSCP (Windows)

### Step 1: Download WinSCP
Download from: https://winscp.net/

### Step 2: Connect
1. Open WinSCP
2. **File protocol**: SFTP
3. **Host name**: `145.14.149.22`
4. **Port number**: `65002`
5. **User name**: `u414283222`
6. **Password**: `n3W]^eM+|;m?`
7. Click **Login**

### Step 3: Upload
1. Left panel: Your local project
2. Right panel: Remote server path
3. Navigate to: `/home/u414283222/domains/alemtayaz.com/public_html/newcode`
4. Select files and click **Upload**

---

## Method 3: Using Hostinger File Manager

### Step 1: Access File Manager
1. Login to Hostinger hPanel
2. Go to **Files** → **File Manager**

### Step 2: Navigate to Directory
1. Navigate to: `domains/alemtayaz.com/public_html/newcode`
2. Create folder if it doesn't exist

### Step 3: Upload Files
1. Click **Upload** button
2. Select files from your computer
3. Wait for upload to complete

**Note**: This method is slower for large projects. Use FTP/SFTP for better performance.

---

## Files to Upload

### ✅ Upload These:
- `app/` (entire folder)
- `bootstrap/` (entire folder)
- `config/` (entire folder)
- `database/` (entire folder)
- `public/` (entire folder)
- `resources/` (entire folder)
- `routes/` (entire folder)
- `storage/` (entire folder - but exclude log files)
- `scripts/` (entire folder)
- `artisan`
- `composer.json`
- `composer.lock`
- `.htaccess` (if exists in root)
- All `.md` files (documentation)

### ❌ Don't Upload:
- `node_modules/` (too large, not needed)
- `.git/` (version control, not needed on server)
- `.env` (create new on server)
- `storage/logs/*.log` (log files)
- `vendor/` (will install via composer on server)
- `.idea/`, `.vscode/` (IDE files)

---

## After Upload - Next Steps

### 1. Connect via SSH
```bash
ssh -p 65002 u414283222@145.14.149.22
# Password: n3W]^eM+|;m?
```

### 2. Navigate to Project
```bash
cd /home/u414283222/domains/alemtayaz.com/public_html/newcode
```

### 3. Install Dependencies
```bash
composer install --optimize-autoloader --no-dev
```

### 4. Set Permissions
```bash
chmod -R 775 storage
chmod -R 775 bootstrap/cache
```

### 5. Create .env File
```bash
cp .env.example .env
# Or create manually
nano .env
```

### 6. Generate App Key
```bash
php artisan key:generate
```

### 7. Create Storage Link
```bash
php artisan storage:link
```

### 8. Cache Configuration
```bash
php artisan config:cache
php artisan route:cache
php artisan view:cache
php artisan optimize
```

### 9. Configure Database
- Go to Hostinger hPanel → Databases → MySQL Databases
- Create database and user
- Import your SQL file via phpMyAdmin
- Update `.env` with database credentials

### 10. Set Document Root
In Hostinger hPanel:
- Go to **Domains** → **Manage**
- Select `newcode.alemtayaz.com`
- Set **Document Root** to: `/home/u414283222/domains/alemtayaz.com/public_html/newcode/public`

---

## Quick Upload Checklist

- [ ] Files prepared locally (composer install --no-dev)
- [ ] Connected to FTP/SFTP server
- [ ] Navigated to correct remote directory
- [ ] Uploaded all necessary files
- [ ] Excluded node_modules, .git, .env
- [ ] Connected via SSH
- [ ] Installed composer dependencies
- [ ] Set file permissions
- [ ] Created .env file
- [ ] Configured database
- [ ] Set document root
- [ ] Tested website

---

## Troubleshooting Upload

### Upload Fails
- Check internet connection
- Verify FTP credentials
- Try different FTP client
- Check server disk space

### Files Not Appearing
- Refresh FTP client
- Check correct directory path
- Verify file permissions

### Upload Too Slow
- Use SFTP instead of FTP
- Compress files, upload, then extract on server
- Upload during off-peak hours

---

## Estimated Upload Time

- **Small project** (< 50 MB): 5-10 minutes
- **Medium project** (50-200 MB): 10-30 minutes
- **Large project** (> 200 MB): 30-60 minutes

**Tip**: Upload `vendor/` folder separately or install via composer on server for faster upload.

---

## Need Help?

- **FileZilla Support**: https://filezilla-project.org/support.php
- **WinSCP Support**: https://winscp.net/eng/docs/start
- **Hostinger Support**: Live chat in hPanel

