#!/bin/bash
set -e

sudo apt-get update -y >/dev/null 2>&1 || true
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y php-cli php-mysql mariadb-server >/dev/null 2>&1 || true
sudo service mariadb start

sudo mysql -u root -e "CREATE DATABASE IF NOT EXISTS cakebliss_db; ALTER USER 'root'@'localhost' IDENTIFIED VIA mysql_native_password USING PASSWORD(''); CREATE USER IF NOT EXISTS 'root'@'127.0.0.1' IDENTIFIED BY ''; GRANT ALL PRIVILEGES ON *.* TO 'root'@'127.0.0.1' WITH GRANT OPTION; FLUSH PRIVILEGES;"
sudo mysql -u root --force cakebliss_db < "/workspaces/cakebliss/cakebliss_db (3).sql"

/usr/bin/php -d display_errors=1 -S 0.0.0.0:8080 -t /workspaces
