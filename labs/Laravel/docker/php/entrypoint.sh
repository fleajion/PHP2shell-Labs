#!/bin/sh
set -eu

cd /var/www/html

if [ ! -f .env ]; then
    cp .env.example .env
fi

composer install --no-interaction --prefer-dist

mkdir -p /var/lib/laravel
if [ ! -f /var/lib/laravel/database.sqlite ]; then
    if [ -f database/database.sqlite ]; then
        cp database/database.sqlite /var/lib/laravel/database.sqlite
    else
        touch /var/lib/laravel/database.sqlite
    fi
fi

chown www-data:www-data /var/lib/laravel /var/lib/laravel/database.sqlite
chmod 775 /var/lib/laravel
chmod 664 /var/lib/laravel/database.sqlite

if ! grep -q '^APP_KEY=base64:.' .env; then
    php artisan key:generate --force
fi

php artisan migrate --force

exec php-fpm
