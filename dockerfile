FROM php:8.4-cli

RUN apt-get update -y && \
    apt-get install -y sendmail \
    libzip-dev \
    libxml2-dev

RUN docker-php-ext-install \
    zip

# COPY ./php.user.ini /usr/local/etc/php/conf.d/php.user.ini

ENV COMPOSER_MEMORY_LIMIT -1

WORKDIR /var/www/html

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
