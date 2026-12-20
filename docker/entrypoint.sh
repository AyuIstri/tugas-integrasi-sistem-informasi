#!/bin/sh
set -e
cd /app
[ -f .env ] || cp .env.example .env
grep -q '^APP_KEY=base64' .env || php artisan key:generate --force
composer install --no-interaction --prefer-dist
touch database/integrasi_mahasiswa.sqlite
php artisan migrate:fresh --seed --force
exec php artisan serve --host=0.0.0.0 --port=8000
