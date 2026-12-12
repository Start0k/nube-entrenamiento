FROM php:8.3-apache

RUN docker-php-ext-install pdo_mysql

RUN apt-get update && apt-get install -y curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html

COPY fuente/servicio/ .

EXPOSE 80

CMD ["apache2-foreground"]
