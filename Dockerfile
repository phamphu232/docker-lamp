FROM docker.io/ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# 1. Setup User First
ARG USER_ID=1000
ARG GROUP_ID=1000
RUN groupmod -g ${GROUP_ID} www-data || groupadd -g ${GROUP_ID} www-data \
    && usermod -u ${USER_ID} -g www-data www-data

# 2. Consolidate System Installs
RUN apt-get update && apt-get install -y --no-install-recommends \
    fontconfig fonts-dejavu-core libxrender1 mariadb-client ftp \
    && rm -rf /var/lib/apt/lists/*

# 3. Copy and Execute in fewer layers
COPY script/install-apache /script/install-apache
COPY script/install-php /script/install-php
COPY entrypoint /entrypoint
RUN chmod 777 /script/* /entrypoint \
    && /script/install-apache ${USER_ID} ${GROUP_ID} \
    && /script/install-php 5.6 dev \
    && /script/install-php 7.2 dev \
    && /script/install-php 7.3 dev \
    && /script/install-php 8.3 dev \
    && chown -R www-data:www-data /var/www

# 4. Global Tools
## Install wkhtmltopdf
RUN curl -LO https://github.com/wkhtmltopdf/packaging/releases/download/0.12.6.1-2/wkhtmltox_0.12.6.1-2.jammy_amd64.deb \
    && apt-get install -y ./wkhtmltox_0.12.6.1-2.jammy_amd64.deb || apt-get install -f -y \
    && rm wkhtmltox_0.12.6.1-2.jammy_amd64.deb

## Install composer
COPY --from=composer:2.7.7 /usr/bin/composer /usr/bin/composer

RUN chown -R www-data:www-data /script
# USER www-data
WORKDIR /var/www
EXPOSE 80 443
ENTRYPOINT ["/entrypoint"]