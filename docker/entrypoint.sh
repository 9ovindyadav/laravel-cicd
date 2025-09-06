#!/bin/sh

if [ "$STORAGE_PERMISSION" = "true" ]; then
  chmod -R 777 /var/www/storage/
fi

# Run migrations if needed
if [ "$RUN_MIGRATIONS" = "true" ]; then
  sleep 5
  echo "Running migrations..."
  php artisan migrate --force
fi

# Cache views and config if needed
if [ "$CACHE_ASSETS" = "true" ]; then
  echo "Caching Laravel configuration and views..."
  php artisan config:cache
  php artisan view:cache
fi

# Check which process to run
case "$APP_ROLE" in
  "scheduler")
    echo "Setting up cron job for Laravel Scheduler..."
  
    mkdir -p /var/spool/cron/crontabs

    echo "* * * * * /usr/local/bin/php /var/www/artisan schedule:work >> /var/log/cron.log 2>&1" > /var/spool/cron/crontabs/root

    chmod 600 /var/spool/cron/crontabs/root

    echo "Starting cron daemon..."
    exec cron -f
    ;;
  "job")
    echo "Starting Laravel Horizon..."
    exec php artisan horizon
    ;;
  *)
    echo "Starting PHP-FPM..."
    exec php-fpm
    ;;
esac
