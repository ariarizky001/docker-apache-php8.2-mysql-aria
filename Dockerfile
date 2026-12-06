FROM php:8.2-apache

RUN apt-get update
RUN apt-get install -y git libzip-dev zip unzip libpng-dev libxml2-dev libcurl4-openssl-dev
RUN docker-php-ext-install pdo pdo_mysql zip mbstring xml dom curl gd bcmath
RUN a2enmod rewrite
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# install lets encrypt
RUN apt-get -y install certbot python3-certbot-apache

# Configure Apache DocumentRoot to Laravel public folder
RUN sed -i 's|/var/www/html|/var/www/html/public|g' /etc/apache2/sites-available/000-default.conf
RUN sed -i '/<Directory \/var\/www\/>/,/<\/Directory>/ s/AllowOverride None/AllowOverride All/' /etc/apache2/apache2.conf

# Set working directory
WORKDIR /var/www/html

# Set permissions
RUN chown -R www-data:www-data /var/www/html
RUN chmod -R 755 /var/www/html

EXPOSE 80 443

CMD ["apache2-foreground"]
