#!/bin/sh
set -eu

cd /var/www/html

if [ ! -f .env ]; then
    cp .env.example .env
fi

composer install --no-interaction --prefer-dist

mkdir -p database
if [ ! -f database/database.sqlite ]; then
    touch database/database.sqlite
fi

if ! grep -q '^APP_KEY=base64:.' .env; then
    php artisan key:generate --force
fi

php artisan migrate --force

exec php-fpm
