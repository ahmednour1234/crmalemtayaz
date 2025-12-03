# Quick Deployment Steps - Hostinger

## 🚀 Fast Track Deployment

### 1. Prepare Files Locally
```bash
composer install --optimize-autoloader --no-dev
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

### 2. Upload to Hostinger
- **FTP Host**: `ftp.yourdomain.com`
- **Upload to**: `public_html/`
- **Document Root**: Set to `public_html/public`

### 3. Database Setup
1. Create database in Hostinger hPanel
2. Import SQL file via phpMyAdmin
3. Update `.env` with database credentials

### 4. Configure .env
```env
APP_ENV=production
APP_DEBUG=false
APP_URL=https://yourdomain.com
DB_HOST=localhost
DB_DATABASE=your_db_name
DB_USERNAME=your_db_user
DB_PASSWORD=your_db_pass
```

### 5. Set Permissions
- `storage/` → 775
- `bootstrap/cache/` → 775

### 6. Final Steps
```bash
php artisan key:generate
php artisan storage:link
php artisan optimize
```

### 7. Test
Visit: `https://yourdomain.com`

---

## ⚠️ Common Issues

**500 Error**: Check `.env` and file permissions
**Database Error**: Verify credentials in `.env`
**404 Error**: Check document root and `.htaccess`

---

## 📞 Need Help?
- Hostinger Support: Live chat in hPanel
- Check logs: `storage/logs/laravel.log`

