#!/bin/bash
set -e

sudo service mariadb start || sudo service mysql start

mysql -u root -e "CREATE DATABASE IF NOT EXISTS cakebliss_db;"
mysql -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED VIA mysql_native_password USING PASSWORD(''); CREATE USER IF NOT EXISTS 'root'@'127.0.0.1' IDENTIFIED BY ''; GRANT ALL PRIVILEGES ON *.* TO 'root'@'127.0.0.1' WITH GRANT OPTION; FLUSH PRIVILEGES;"

if [ -f "cakebliss_db (3).sql" ]; then
  mysql -u root cakebliss_db < "cakebliss_db (3).sql"
fi
