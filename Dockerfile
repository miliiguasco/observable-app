FROM php:8.2-cli


# Instalar extensiones básicas
RUN apt-get update && apt-get install -y \
git unzip libpq-dev \
&& docker-php-ext-install pdo pdo_pgsql


# Instalar Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer


WORKDIR /app


CMD ["php", "-S", "0.0.0.0:8000", "-t", "public"]