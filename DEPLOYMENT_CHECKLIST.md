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
