FROM php:8.4-cli
RUN apt-get update && apt-get install -y --no-install-recommends git unzip python3 sqlite3 libsqlite3-dev \
    && docker-php-ext-install pdo_sqlite \
    && rm -rf /var/lib/apt/lists/*
COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer
COPY docker/entrypoint.sh /entrypoint.sh
WORKDIR /app
EXPOSE 8000
ENTRYPOINT ["sh", "/entrypoint.sh"]
