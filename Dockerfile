# PHP 8.3 + Apache with PHP-FFI, serving Pluto (.pluto / .plutw) files
# through pluto_backend/invoke.php.
FROM php:8.3-apache

# Apache virtual host with the rewrite rules from README.md.
COPY docker/pluto.conf /etc/apache2/sites-available/pluto.conf

# Enable mod_rewrite (used by the .pluto/.plutw rewrite rules) and
# disable the default site in favour of our own virtual host.
RUN a2enmod rewrite \
 && a2dissite 000-default \
 && a2ensite pluto

# Install php-ffi and pluto
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl libffi-dev \
 && docker-php-ext-install ffi \
 && echo "ffi.enable=1" > /usr/local/etc/php/conf.d/zz-ffi.ini \
 && curl -fsSL https://calamity-inc.github.io/deb-repo/key.gpg -o /usr/share/keyrings/calamity-inc.gpg \
 && echo "deb [signed-by=/usr/share/keyrings/calamity-inc.gpg] https://calamity-inc.github.io/deb-repo/ buster main" > /etc/apt/sources.list.d/calamity-inc.list \
 && apt-get update \
 && apt-get install -y --no-install-recommends pluto \
 && rm -rf /var/lib/apt/lists/*

# Application code. invoke.php expects to live at /pluto_backend/invoke.php
# relative to the document root (/var/www/html).
COPY pluto_backend/ /var/www/html/pluto_backend/
COPY example.plutw /var/www/html/example.plutw

EXPOSE 80
