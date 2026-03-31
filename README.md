# docker-lamp


## Setup

```
## Build image
docker build --no-cache -t php-apache:v1 -f ./Dockerfile .

## Start container
docker compose up -d
```

## Useful commands

```
docker run -it --name app-test --rm php-apache:v1

## Install Other PHP Version(if needed)
docker exec -it app bash -c "/script/install-php 8.4 dev"

## Stop container
docker compose stop -t 0 app

## Remove container
docker compose rm -f app

## Start container
docker compose up -d app

## Logs
docker compose logs app

## List containers
docker ps
```

## Change default php version
```
PHP_VERSION=7.3
update-alternatives --set php $(which php${PHP_VERSION}) \
&& update-alternatives --set phar $(which phar${PHP_VERSION}) \
&& update-alternatives --set phar.phar $(which phar.phar${PHP_VERSION}) \
&& update-alternatives --set phpize $(which phpize${PHP_VERSION}) \
&& update-alternatives --set php-config $(which php-config${PHP_VERSION})
```

```
## Sample configuration file: 
# apache2/sites-enabled/hello-world.conf
<VirtualHost *:80>
  ServerAdmin  phamphu232@gmail.com
  ServerName   hello-world.local
  ServerAlias  foo.example.com bar.example.com others.example.com
  DocumentRoot /var/www/hello-world/public

  ErrorLog  /var/www/error_log
  CustomLog /var/www/access_log common

  <Directory "/var/www/hello-world/public">
    Options FollowSymLinks
    AllowOverride All
    Require all granted
    Allow from all
  </Directory>

  <FilesMatch \.php$>
    # For Apache version 2.4.10 and above, use SetHandler to run PHP as a fastCGI process server
    SetHandler "proxy:unix:/run/php/php7.3-fpm.sock|fcgi://localhost"
  </FilesMatch>
</VirtualHost>


## phpMyAdmin configuration options
# Download https://www.phpmyadmin.net/downloads/
# Copy and Edit /var/www/phpmyadmin/config.sample.inc.php 
Alias /phpmyadmin /var/www/phpmyadmin
```