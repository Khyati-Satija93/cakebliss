#!/bin/bash
set -e

sudo apt-get update
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y mariadb-server
sudo docker-php-ext-install mysqli pdo pdo_mysql || true

sudo service mariadb start

sudo mysql -u root -e "CREATE DATABASE IF NOT EXISTS cakebliss_db;"
sudo mysql -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED VIA mysql_native_password USING PASSWORD(''); CREATE USER IF NOT EXISTS 'root'@'127.0.0.1' IDENTIFIED BY ''; GRANT ALL PRIVILEGES ON *.* TO 'root'@'127.0.0.1' WITH GRANT OPTION; FLUSH PRIVILEGES;"

if [ -f "cakebliss_db (3).sql" ]; then
  sudo mysql -u root cakebliss_db < "cakebliss_db (3).sql"
fi
