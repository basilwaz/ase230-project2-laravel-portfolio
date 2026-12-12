#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
docker info >/dev/null
docker compose version
cp env.example .env
docker compose config --quiet
docker compose build
mkdir -p laravel

# Use PHP and Composer inside Docker, including on the first run.
docker compose run --rm --no-deps -T -e COMPOSER_ALLOW_SUPERUSER=1 \
    --env-from-file .env -v "$PWD/api-src:/source:ro" php sh -es <<'INSTALL'
if [ ! -f artisan ]; then
    composer create-project laravel/laravel . "^13.0" --no-install --no-scripts --no-interaction
fi

if [ ! -f .env ]; then
    cat >.env <<CONFIG
APP_NAME="Movie Collection"
APP_ENV=local
APP_KEY=
APP_DEBUG=false
APP_URL=http://localhost:8000
DB_CONNECTION=mysql
DB_HOST=mysql
DB_PORT=3306
DB_DATABASE=$MYSQL_DATABASE
DB_USERNAME=$MYSQL_USER
DB_PASSWORD=$MYSQL_PASSWORD
SESSION_DRIVER=file
CACHE_STORE=file
QUEUE_CONNECTION=sync
CONFIG
fi

composer install --no-interaction --no-scripts --prefer-dist
php artisan package:discover
if ! grep -q '^APP_KEY=base64:' .env; then
    php artisan key:generate --force
fi
if [ ! -f config/sanctum.php ]; then
    php artisan install:api --no-interaction --without-migration-prompt
fi
cp -R /source/. .
chown -R www-data:www-data storage bootstrap/cache
INSTALL

docker compose up -d --wait --wait-timeout 180
docker compose exec -T php php artisan migrate --seed --force
docker compose ps
echo "Movie API: http://localhost:${API_PORT:-8000}/api/movies"
echo "Tests: bash test_curl.sh"
echo "Stop: docker compose down"
