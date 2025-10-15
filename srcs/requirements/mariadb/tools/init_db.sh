#!/bin/bash

set -e

MYSQL_ROOT_PASSWORD=$(cat /run/secrets/db_root_password)
MYSQL_ADMIN_PASSWORD=$(cat /run/secrets/admin_password)
MYSQL_USER_PASSWORD=$(cat /run/secrets/db_password)

# lance mariadb
mysqld_safe &

# attendre que mariadb soit pret
until mysqladmin ping --silent; do
	sleep 2
done

mysql -u root <<EOSQL
ALTER USER 'root'@'localhost' IDENTIFIED BY '$(MYSQL_ROOT_PASSWORD)';
CREATE DATABASE IF NOT EXISTS \`$MYSQL_DATABASE\`;
CREATE USER IF NOT EXISTS '$MYSQL_ADMIN'@'%' IDENTIFIED BY '$MYSQL_ADMIN_PASSWORD';
CREATE USER IF NOT EXISTS '$MYSQL_USER'@'%' IDENTIFIED BY '$MYSQL_USER_PASSWORD';
GRANT ALL PRIVILEGES ON \`$MYSQL_DATABASE\`.* TO '$MYSQL_USER'@'%';
FLUSH PRIVILEGES;
EOSQL

mysqladmin shutdown

exec mysqld_safe
